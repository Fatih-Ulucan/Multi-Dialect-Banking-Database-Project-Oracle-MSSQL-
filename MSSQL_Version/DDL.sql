
DROP TABLE IF EXISTS loan_payments;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS cards;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS branches;
DROP TABLE IF EXISTS account_types;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS cities;
DROP TABLE IF EXISTS countries;

CREATE TABLE countries (
    id INT NOT NULL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE cities (
    id INT NOT NULL PRIMARY KEY,
    country_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    CONSTRAINT fk_city_country FOREIGN KEY (country_id) REFERENCES countries (id)
);

CREATE TABLE addresses (
    id INT NOT NULL PRIMARY KEY,
    street VARCHAR(150) NOT NULL,
    building_number INT,
    postal_code VARCHAR(10),
    city_id INT NOT NULL,
    CONSTRAINT fk_addr_city FOREIGN KEY (city_id) REFERENCES cities (id)
);

CREATE TABLE account_types (
    id INT NOT NULL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    interest_rate DECIMAL(5,4) DEFAULT 0
);

CREATE TABLE branches (
    id INT NOT NULL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    address_id INT NOT NULL,
    CONSTRAINT fk_branch_addr FOREIGN KEY (address_id) REFERENCES addresses (id)
);

CREATE TABLE employees (
    id INT NOT NULL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    position VARCHAR(100),
    hire_date DATE,
    branch_id INT,
    CONSTRAINT fk_emp_branch FOREIGN KEY (branch_id) REFERENCES branches (id)
);

CREATE TABLE customers (
    id INT NOT NULL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    phone VARCHAR(30),
    annual_income DECIMAL(15,2),
    join_date DATE,
    customer_tier VARCHAR(20),
    address_id INT NOT NULL,
    primary_employee_id INT,
    CONSTRAINT fk_cust_addr FOREIGN KEY (address_id) REFERENCES addresses (id),
    CONSTRAINT fk_cust_emp FOREIGN KEY (primary_employee_id) REFERENCES employees (id)
);

CREATE TABLE accounts (
    id INT NOT NULL PRIMARY KEY,
    customer_id INT NOT NULL,
    branch_id INT,
    account_type_id INT NOT NULL,
    account_number VARCHAR(20) NOT NULL,
    balance DECIMAL(15,2) NOT NULL,
    open_date DATE,
    status VARCHAR(20),
    CONSTRAINT fk_acct_cust FOREIGN KEY (customer_id) REFERENCES customers (id),
    CONSTRAINT fk_acct_branch FOREIGN KEY (branch_id) REFERENCES branches (id),
    CONSTRAINT fk_acct_type FOREIGN KEY (account_type_id) REFERENCES account_types (id)
);

CREATE TABLE cards (
    id INT NOT NULL PRIMARY KEY,
    account_id INT NOT NULL,
    card_number VARCHAR(16),
    expiration_date DATE,
    cvv VARCHAR(3),
    is_active VARCHAR(20) DEFAULT 'Active',
    CONSTRAINT fk_card_acct FOREIGN KEY (account_id) REFERENCES accounts (id)
);

CREATE TABLE loans (
    id INT NOT NULL PRIMARY KEY,
    customer_id INT NOT NULL,
    approving_employee_id INT,
    loan_amount DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    loan_type VARCHAR(50),
    term_months INT,
    start_date DATE,
    status VARCHAR(20),
    CONSTRAINT fk_loan_cust FOREIGN KEY (customer_id) REFERENCES customers (id),
    CONSTRAINT fk_loan_emp FOREIGN KEY (approving_employee_id) REFERENCES employees (id)
);

CREATE TABLE transactions (
    id INT NOT NULL PRIMARY KEY,
    from_account_id INT,
    to_account_id INT,
    transaction_date DATETIME, 
    amount DECIMAL(15,2),
    transaction_type VARCHAR(50),
    description VARCHAR(200),
    CONSTRAINT fk_trans_from FOREIGN KEY (from_account_id) REFERENCES accounts (id),
    CONSTRAINT fk_trans_to FOREIGN KEY (to_account_id) REFERENCES accounts (id)
);

CREATE TABLE loan_payments (
    id INT NOT NULL PRIMARY KEY,
    loan_id INT NOT NULL,
    transaction_id INT,
    due_date DATE,
    payment_date DATE,
    amount_due DECIMAL(15,2),
    status VARCHAR(20),
    CONSTRAINT fk_pay_loan FOREIGN KEY (loan_id) REFERENCES loans (id),
    CONSTRAINT fk_pay_trans FOREIGN KEY (transaction_id) REFERENCES transactions (id)
);