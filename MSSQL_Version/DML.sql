INSERT INTO countries VALUES (1, 'Poland');
INSERT INTO countries VALUES (2, 'Germany');

INSERT INTO cities VALUES (1, 1, 'Warsaw');
INSERT INTO cities VALUES (2, 1, 'Krakow');
INSERT INTO cities VALUES (3, 1, 'Gdansk');

INSERT INTO addresses VALUES (1, 'Zlota', 44, '00-120', 1);
INSERT INTO addresses VALUES (2, 'Szewska', 2, '31-009', 2);
INSERT INTO addresses VALUES (3, 'Dluga', 30, '80-833', 3);
INSERT INTO addresses VALUES (4, 'Emilii Plater', 53, '00-100', 1);
INSERT INTO addresses VALUES (5, 'Florianska', 12, '31-001', 2);
INSERT INTO addresses VALUES (6, 'Marszalkowska', 1, '00-624', 1);

INSERT INTO account_types VALUES (1, 'Checking', 0.00);
INSERT INTO account_types VALUES (2, 'Savings', 0.05);
INSERT INTO account_types VALUES (3, 'Business', 0.01);

INSERT INTO branches VALUES (1, 'Warsaw Center', 4);
INSERT INTO branches VALUES (2, 'Krakow Old Town', 5);

INSERT INTO employees VALUES (101, 'Jan', 'Kowalski', 'Manager', '2015-01-01', 1);
INSERT INTO employees VALUES (102, 'Anna', 'Nowak', 'Officer', '2018-05-20', 2);
INSERT INTO employees VALUES (103, 'Marek', 'Lis', 'Loan Officer', '2020-01-10', 1);

INSERT INTO customers VALUES (1, 'Piotr', 'Wisniewski', 'piotr@mail.com', '123456789', 120000, GETDATE(), 'Premium', 1, 101);
INSERT INTO customers VALUES (2, 'Ewa', 'Zielinska', 'ewa@mail.com', '987654321', 80000, GETDATE(), 'Standard', 2, 102);
INSERT INTO customers VALUES (3, 'Robert', 'Lewy', 'robert@goal.com', '555666777', 5000000, GETDATE(), 'Private', 6, 101);

INSERT INTO accounts VALUES (1001, 1, 1, 1, 'PL00001', 5000.00, GETDATE(), 'Active');
INSERT INTO accounts VALUES (1002, 1, 1, 2, 'PL00002', 20000.00, GETDATE(), 'Active');
INSERT INTO accounts VALUES (1003, 2, 2, 1, 'PL00003', 3500.00, GETDATE(), 'Active');
INSERT INTO accounts VALUES (1004, 3, 1, 2, 'PL00004', 1000000.00, GETDATE(), 'Active');

INSERT INTO cards VALUES (1, 1001, '4111222233334444', '2028-01-01', '123', 'Active');
INSERT INTO cards VALUES (2, 1003, '5555666677778888', '2027-05-01', '999', 'Active');

INSERT INTO loans VALUES (500, 1, 103, 100000, 8.5, 'Mortgage', 120, GETDATE(), 'Active');
INSERT INTO loans VALUES (501, 2, 102, 20000, 10.0, 'Personal', 24, GETDATE(), 'Active');

INSERT INTO transactions VALUES (1, NULL, 1001, GETDATE(), 1000, 'Deposit', 'Salary');
INSERT INTO transactions VALUES (2, 1001, 1003, GETDATE(), 200, 'Transfer', 'Gift');

INSERT INTO loan_payments VALUES (1, 500, NULL, DATEADD(day, 30, GETDATE()), NULL, 1200, 'Pending');
