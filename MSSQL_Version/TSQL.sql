--   PROCEDURE 1: APPLY MONTHLY INTEREST

IF OBJECT_ID('ApplyMonthlyInterest', 'P') IS NOT NULL
DROP PROCEDURE ApplyMonthlyInterest;
GO

CREATE PROCEDURE ApplyMonthlyInterest
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @AccountId int;
    DECLARE @Balance decimal(15,2);
    DECLARE @InterestRate decimal(5,4);
    DECLARE @InterestAmount decimal(15,2);

    DECLARE c_savings CURSOR FOR
    SELECT a.id, a.balance, t.interest_rate
    FROM accounts a
    JOIN account_types t ON a.account_type_id = t.id
    WHERE t.name = 'Savings' AND a.status = 'Active';

    OPEN c_savings;
    FETCH NEXT FROM c_savings INTO @AccountId, @Balance, @InterestRate;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        IF @InterestRate > 0
        BEGIN
            SET @InterestAmount = ROUND(@Balance * @InterestRate, 2);

            IF @InterestAmount > 0
            BEGIN
                UPDATE accounts 
                SET balance = balance + @InterestAmount
                WHERE id = @AccountId;

                DECLARE @NewTransId int;
                SELECT @NewTransId = ISNULL(MAX(id), 0) + 1 FROM transactions;

                INSERT INTO transactions (id, to_account_id, transaction_date, amount, transaction_type, description)
                VALUES (@NewTransId, @AccountId, GETDATE(), @InterestAmount, 'Interest', 'Monthly Interest');

                PRINT 'Added interest: ' + CAST(@InterestAmount AS VARCHAR(20)) + ' to account: ' + CAST(@AccountId AS VARCHAR(10));
            END
        END
        FETCH NEXT FROM c_savings INTO @AccountId, @Balance, @InterestRate;
    END;

    CLOSE c_savings;
    DEALLOCATE c_savings;
END;
GO

--   PROCEDURE 2: MAKE TRANSFER
IF OBJECT_ID('MakeTransfer', 'P') IS NOT NULL
DROP PROCEDURE MakeTransfer;
GO

CREATE PROCEDURE MakeTransfer 
    @FromId int, 
    @ToId int, 
    @Amount decimal(15,2)
AS
BEGIN
    SET NOCOUNT ON;

    IF @FromId NOT IN (SELECT id FROM accounts)
    BEGIN
        PRINT 'Error: Sender account does not exist.';
        RETURN;
    END

    IF @ToId NOT IN (SELECT id FROM accounts)
    BEGIN
        PRINT 'Error: Receiver account does not exist.';
        RETURN;
    END

    DECLARE @CurrentBalance decimal(15,2);
    SELECT @CurrentBalance = balance FROM accounts WHERE id = @FromId;

    IF @CurrentBalance < @Amount
    BEGIN
        PRINT 'Error: Not enough money.';
        RETURN;
    END

    BEGIN TRY
        BEGIN TRANSACTION;
            UPDATE accounts SET balance = balance - @Amount WHERE id = @FromId;
            UPDATE accounts SET balance = balance + @Amount WHERE id = @ToId;

            DECLARE @NewTransId int;
            SELECT @NewTransId = ISNULL(MAX(id), 0) + 1 FROM transactions;

            INSERT INTO transactions (id, from_account_id, to_account_id, transaction_date, amount, transaction_type, description)
            VALUES (@NewTransId, @FromId, @ToId, GETDATE(), @Amount, 'Transfer', 'Money Transfer');

        COMMIT TRANSACTION;
        PRINT 'Transfer successful.';
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT 'Transaction failed!';
    END CATCH
END;
GO

--   TRIGGER 1: CHECK BALANCE
IF OBJECT_ID('trg_CheckBalance', 'TR') IS NOT NULL
DROP TRIGGER trg_CheckBalance;
GO

CREATE TRIGGER trg_CheckBalance
ON transactions
FOR INSERT
AS
BEGIN
    DECLARE @FromAcc int;
    DECLARE @Amount decimal(15,2);
    DECLARE @CurrBalance decimal(15,2);

    SELECT @FromAcc = from_account_id, @Amount = amount FROM Inserted;

    IF @FromAcc IS NOT NULL
    BEGIN
        SELECT @CurrBalance = balance FROM accounts WHERE id = @FromAcc;
        
        IF @CurrBalance < @Amount
        BEGIN
            RAISERROR('Insufficient funds.', 16, 1);
            ROLLBACK;
        END
    END
END;
GO

 --  TRIGGER 2: AUTO CLOSE LOAN
IF OBJECT_ID('trg_UpdateLoanStatus', 'TR') IS NOT NULL
DROP TRIGGER trg_UpdateLoanStatus;
GO

CREATE TRIGGER trg_UpdateLoanStatus
ON loan_payments
AFTER INSERT
AS
BEGIN
    DECLARE @LoanId int;
    DECLARE @TotalPaid decimal(15,2);
    DECLARE @LoanTotal decimal(15,2);

    SELECT @LoanId = loan_id FROM Inserted;

    SELECT @TotalPaid = SUM(amount_due) 
    FROM loan_payments 
    WHERE loan_id = @LoanId AND status = 'Paid';

    SELECT @LoanTotal = loan_amount 
    FROM loans 
    WHERE id = @LoanId;

    IF @TotalPaid >= @LoanTotal
    BEGIN
        UPDATE loans
        SET status = 'Paid Off'
        WHERE id = @LoanId;
    END
END;
GO

--   TEST CODE
PRINT '--- Testing Procedures ---';
EXEC ApplyMonthlyInterest;
GO

EXEC MakeTransfer @FromId = 1001, @ToId = 1002, @Amount = 50;
GO