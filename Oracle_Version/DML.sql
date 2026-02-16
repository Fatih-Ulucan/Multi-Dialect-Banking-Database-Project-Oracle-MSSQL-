INSERT INTO countries (id, name) VALUES (1, 'Poland');
INSERT INTO countries (id, name) VALUES (2, 'Germany');
INSERT INTO countries (id, name) VALUES (3, 'USA');

INSERT INTO cities (id, country_id, name) VALUES (1, 1, 'Warsaw');
INSERT INTO cities (id, country_id, name) VALUES (2, 1, 'Krakow');
INSERT INTO cities (id, country_id, name) VALUES (3, 1, 'Gdansk');
INSERT INTO cities (id, country_id, name) VALUES (4, 1, 'Wroclaw');
INSERT INTO cities (id, country_id, name) VALUES (5, 1, 'Poznan');

INSERT INTO addresses (id, street, building_number, postal_code, city_id) 
VALUES (1, 'Aleje Jerozolimskie', 120, '02-001', 1); -- Warsaw Center Branch

INSERT INTO addresses (id, street, building_number, postal_code, city_id) 
VALUES (2, 'Rynek Glowny', 15, '30-001', 2); -- Krakow Old Town Branch

INSERT INTO addresses (id, street, building_number, postal_code, city_id) 
VALUES (3, 'Dluga', 45, '80-001', 3); -- Gdansk Port Branch

INSERT INTO addresses (id, street, building_number, postal_code, city_id) 
VALUES (6, 'Koszykowa', 86, '02-008', 1); -- PJATK yakını (Warsaw)

INSERT INTO addresses (id, street, building_number, postal_code, city_id) 
VALUES (7, 'Zlota', 44, '00-120', 1); -- Lüks daire (Warsaw)

INSERT INTO addresses (id, street, building_number, postal_code, city_id) 
VALUES (8, 'Florianska', 10, '31-010', 2); -- Krakow

INSERT INTO addresses (id, street, building_number, postal_code, city_id) 
VALUES (9, 'Piotrkowska', 99, '90-001', 5); -- Poznan (aslında Lodz caddesi ama örnek olsun)

INSERT INTO addresses (id, street, building_number, postal_code, city_id) 
VALUES (10, 'Marszalkowska', 1, '00-624', 1); -- Warsaw


INSERT INTO account_types (id, name, interest_rate) VALUES (1, 'Standard Checking', 0.000);
INSERT INTO account_types (id, name, interest_rate) VALUES (2, 'Student Account', 0.000);
INSERT INTO account_types (id, name, interest_rate) VALUES (3, 'Savings Plus', 0.045); -- %4.5 Faiz
INSERT INTO account_types (id, name, interest_rate) VALUES (4, 'Business Pro', 0.010);

INSERT INTO branches (id, name, address_id) VALUES (1, 'Warsaw Central', 1);
INSERT INTO branches (id, name, address_id) VALUES (2, 'Krakow Historic', 2);
INSERT INTO branches (id, name, address_id) VALUES (3, 'Gdansk Maritime', 3);

INSERT INTO employees (id, first_name, last_name, position, hire_date, branch_id) 
VALUES (101, 'Adam', 'Kowalski', 'Branch Manager', TO_DATE('2015-03-01','YYYY-MM-DD'), 1);

INSERT INTO employees (id, first_name, last_name, position, hire_date, branch_id) 
VALUES (102, 'Beata', 'Nowak', 'Senior Loan Officer', TO_DATE('2018-06-15','YYYY-MM-DD'), 1);

INSERT INTO employees (id, first_name, last_name, position, hire_date, branch_id) 
VALUES (103, 'Cezary', 'Pazura', 'Account Manager', TO_DATE('2020-01-10','YYYY-MM-DD'), 2);

INSERT INTO employees (id, first_name, last_name, position, hire_date, branch_id) 
VALUES (104, 'Dorota', 'Weltmeister', 'Teller', TO_DATE('2022-09-01','YYYY-MM-DD'), 3);


INSERT INTO customers (id, first_name, last_name, email, phone, annual_income, join_date, customer_tier, address_id, primary_employee_id)
VALUES (1, 'Jan', 'Student', 's12345@pjwstk.edu.pl', '500111222', 0, TO_DATE('2023-10-01','YYYY-MM-DD'), 'Standard', 6, 103);

INSERT INTO customers (id, first_name, last_name, email, phone, annual_income, join_date, customer_tier, address_id, primary_employee_id)
VALUES (2, 'Robert', 'Lewandowski', 'robert@goal.com', '500999888', 5000000, TO_DATE('2015-01-01','YYYY-MM-DD'), 'Private', 7, 101);

INSERT INTO customers (id, first_name, last_name, email, phone, annual_income, join_date, customer_tier, address_id, primary_employee_id)
VALUES (3, 'Anna', 'Java', 'anna.dev@tech.pl', '500555444', 180000, TO_DATE('2019-05-20','YYYY-MM-DD'), 'Premium', 8, 102);

INSERT INTO customers (id, first_name, last_name, email, phone, annual_income, join_date, customer_tier, address_id, primary_employee_id)
VALUES (4, 'Marek', 'Senior', 'marek1950@mail.com', '500777111', 45000, TO_DATE('2010-11-11','YYYY-MM-DD'), 'Standard', 10, 103);

INSERT INTO customers (id, first_name, last_name, email, phone, annual_income, join_date, customer_tier, address_id, primary_employee_id)
VALUES (5, 'Kasia', 'Startuper', 'ceo@unicorn.pl', '500333999', 300000, TO_DATE('2021-02-15','YYYY-MM-DD'), 'Premium', 9, 101);


INSERT INTO accounts (id, customer_id, branch_id, account_type_id, account_number, balance, open_date, status)
VALUES (1001, 1, 1, 2, 'PL00001111', 1500.50, TO_DATE('2023-10-02','YYYY-MM-DD'), 'Active');

INSERT INTO accounts (id, customer_id, branch_id, account_type_id, account_number, balance, open_date, status)
VALUES (1002, 2, 1, 1, 'PL00002222', 250000.00, TO_DATE('2015-01-02','YYYY-MM-DD'), 'Active');
INSERT INTO accounts (id, customer_id, branch_id, account_type_id, account_number, balance, open_date, status)
VALUES (1003, 2, 1, 3, 'PL00003333', 1000000.00, TO_DATE('2020-05-01','YYYY-MM-DD'), 'Active');

INSERT INTO accounts (id, customer_id, branch_id, account_type_id, account_number, balance, open_date, status)
VALUES (1004, 3, 2, 1, 'PL00004444', 45000.00, TO_DATE('2019-05-21','YYYY-MM-DD'), 'Active');

INSERT INTO accounts (id, customer_id, branch_id, account_type_id, account_number, balance, open_date, status)
VALUES (1005, 5, 3, 4, 'PL00005555', 12000.00, TO_DATE('2021-02-16','YYYY-MM-DD'), 'Active');


INSERT INTO cards (id, account_id, card_number, expiration_date, cvv, is_active)
VALUES (1, 1002, '4000123412341234', TO_DATE('2028-12-31','YYYY-MM-DD'), '999', 'Active');

INSERT INTO cards (id, account_id, card_number, expiration_date, cvv, is_active)
VALUES (2, 1001, '5000432143214321', TO_DATE('2026-10-01','YYYY-MM-DD'), '123', 'Active');

INSERT INTO cards (id, account_id, card_number, expiration_date, cvv, is_active)
VALUES (3, 1004, '4111222233334444', TO_DATE('2027-05-15','YYYY-MM-DD'), '456', 'Active');


INSERT INTO loans (id, customer_id, approving_employee_id, loan_amount, interest_rate, loan_type, term_months, start_date, status)
VALUES (501, 3, 102, 600000.00, 7.50, 'Mortgage', 360, TO_DATE('2022-01-10','YYYY-MM-DD'), 'Active');

INSERT INTO loans (id, customer_id, approving_employee_id, loan_amount, interest_rate, loan_type, term_months, start_date, status)
VALUES (502, 5, 101, 100000.00, 9.00, 'Business', 24, TO_DATE('2023-06-01','YYYY-MM-DD'), 'Active');

INSERT INTO loans (id, customer_id, approving_employee_id, loan_amount, interest_rate, loan_type, term_months, start_date, status)
VALUES (503, 1, 103, 2000.00, 0.00, 'Student', 12, TO_DATE('2024-01-01','YYYY-MM-DD'), 'Active');


INSERT INTO transactions (id, from_account_id, to_account_id, transaction_date, amount, transaction_type, description)
VALUES (100, NULL, 1004, TO_DATE('2025-01-10','YYYY-MM-DD'), 15000.00, 'Deposit', 'Monthly Salary IT Corp');

INSERT INTO transactions (id, from_account_id, to_account_id, transaction_date, amount, transaction_type, description)
VALUES (101, 1001, NULL, TO_DATE('2025-01-11','YYYY-MM-DD'), 200.00, 'Withdrawal', 'ATM Warsaw Central');

INSERT INTO transactions (id, from_account_id, to_account_id, transaction_date, amount, transaction_type, description)
VALUES (102, 1002, 1001, TO_DATE('2025-01-12','YYYY-MM-DD'), 1000.00, 'Transfer', 'Scholarship Grant');

INSERT INTO transactions (id, from_account_id, to_account_id, transaction_date, amount, transaction_type, description)
VALUES (103, 1005, NULL, TO_DATE('2025-01-13','YYYY-MM-DD'), 500.00, 'Payment', 'Office Rent');

INSERT INTO transactions (id, from_account_id, to_account_id, transaction_date, amount, transaction_type, description)
VALUES (104, NULL, 1003, TO_DATE('2025-01-30','YYYY-MM-DD'), 3500.00, 'Interest', 'Monthly Savings Interest');



INSERT INTO loan_payments (id, loan_id, transaction_id, due_date, payment_date, amount_due, status)
VALUES (1, 501, NULL, TO_DATE('2025-02-10','YYYY-MM-DD'), TO_DATE('2025-02-09','YYYY-MM-DD'), 3500.00, 'Paid');

INSERT INTO loan_payments (id, loan_id, transaction_id, due_date, payment_date, amount_due, status)
VALUES (2, 502, NULL, TO_DATE('2025-02-15','YYYY-MM-DD'), NULL, 4500.00, 'Pending');

COMMIT;
