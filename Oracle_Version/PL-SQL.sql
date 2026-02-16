
-- First, we need a sequence for transaction IDs
CREATE SEQUENCE seq_trans_id START WITH 3000 INCREMENT BY 1;

--   PROCEDURE 1: APPLY INTEREST

CREATE OR REPLACE PROCEDURE ApplyMonthlyInterest IS
    v_acc_id    accounts.id%TYPE;
    v_balance   accounts.balance%TYPE;
    v_rate      account_types.interest_rate%TYPE;
    v_interest  NUMBER(15,2);
    v_trans_id  INTEGER;

    CURSOR c_savings IS
        SELECT a.id, a.balance, t.interest_rate
        FROM accounts a
        JOIN account_types t ON a.account_type_id = t.id
        WHERE t.name = 'Savings' AND a.status = 'Active';

BEGIN
    OPEN c_savings;
    LOOP
        FETCH c_savings INTO v_acc_id, v_balance, v_rate;

        EXIT WHEN c_savings%NOTFOUND;

        IF v_rate > 0 THEN
            v_interest := ROUND(v_balance * v_rate, 2);

            IF v_interest > 0 THEN
                UPDATE accounts
                SET balance = balance + v_interest
                WHERE id = v_acc_id;

                SELECT seq_trans_id.NEXTVAL INTO v_trans_id FROM DUAL;

                INSERT INTO transactions (id, to_account_id, transaction_date, amount, transaction_type, description)
                VALUES (v_trans_id, v_acc_id, SYSDATE, v_interest, 'Interest', 'Monthly Interest');

                DBMS_OUTPUT.PUT_LINE('Added interest: ' || v_interest || ' to account: ' || v_acc_id);
            END IF;
        END IF;
    END LOOP;

    CLOSE c_savings;

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Error in procedure: ' || SQLERRM);
END;


--   PROCEDURE 2: MAKE TRANSFER Transfers money between two accounts with checks.
CREATE OR REPLACE PROCEDURE MakeTransfer (
    v_from_id IN accounts.id%TYPE,
    v_to_id   IN accounts.id%TYPE,
    v_amount  IN NUMBER
) IS
    v_cntSender   INTEGER;
    v_cntReceiver INTEGER;
    v_balance     NUMBER(15,2);
    v_trans_id    INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_cntSender FROM accounts WHERE id = v_from_id;
    IF v_cntSender < 1 THEN
        DBMS_OUTPUT.PUT_LINE('Error: Sender account not found.');
        RETURN;
    END IF;

    SELECT COUNT(*) INTO v_cntReceiver FROM accounts WHERE id = v_to_id;
    IF v_cntReceiver < 1 THEN
        DBMS_OUTPUT.PUT_LINE('Error: Receiver account not found.');
        RETURN;
    END IF;

    SELECT balance INTO v_balance FROM accounts WHERE id = v_from_id;

    IF v_balance < v_amount THEN
        raise_application_error(-20001, 'Not enough money in the account!');
    END IF;

    UPDATE accounts SET balance = balance - v_amount WHERE id = v_from_id;

    UPDATE accounts SET balance = balance + v_amount WHERE id = v_to_id;

    SELECT seq_trans_id.NEXTVAL INTO v_trans_id FROM DUAL;

    INSERT INTO transactions (id, from_account_id, to_account_id, transaction_date, amount, transaction_type, description)
    VALUES (v_trans_id, v_from_id, v_to_id, SYSDATE, v_amount, 'Transfer', 'Money Transfer');

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Transfer successful.');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction failed: ' || SQLERRM);
END;


--   TRIGGER 1: CHECK BALANCE (FOR EACH ROW)  Prevents transaction if balance is too low.
CREATE OR REPLACE TRIGGER trg_CheckBalance
BEFORE INSERT ON transactions
FOR EACH ROW
DECLARE
    v_curr_balance NUMBER(15,2);
BEGIN
    IF :NEW.from_account_id IS NOT NULL THEN

        SELECT balance INTO v_curr_balance
        FROM accounts
        WHERE id = :NEW.from_account_id;

        IF v_curr_balance < :NEW.amount THEN
            raise_application_error(-20002, 'Cannot process: Insufficient funds.');
        END IF;
    END IF;
END;


--   TRIGGER 2: AUTO CLOSE LOAN  Updates loan status when full payment is made.
CREATE OR REPLACE TRIGGER trg_UpdateLoanStatus
AFTER INSERT ON loan_payments
FOR EACH ROW
DECLARE
    v_total_paid   NUMBER(15,2);
    v_loan_total   NUMBER(15,2);
BEGIN
    SELECT SUM(amount_due) INTO v_total_paid
    FROM loan_payments
    WHERE loan_id = :NEW.loan_id AND status = 'Paid';

    SELECT loan_amount INTO v_loan_total
    FROM loans
    WHERE id = :NEW.loan_id;

    IF v_total_paid >= v_loan_total THEN
        UPDATE loans
        SET status = 'Paid Off'
        WHERE id = :NEW.loan_id;

        DBMS_OUTPUT.PUT_LINE('Loan ' || :NEW.loan_id || ' is now fully paid.');
    END IF;
END;


--   TEST CODE (Required by project)


-- 1. Test Interest Procedure
BEGIN
    ApplyMonthlyInterest;
END;

-- 2. Test Transfer
BEGIN
    MakeTransfer(1001, 1002, 50);
END;


-- 3. Test Transfer Error (Should fail)
BEGIN
    MakeTransfer(1001, 1002, 1000000);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test passed: Error caught correctly.');
END;
