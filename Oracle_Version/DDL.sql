
CREATE TABLE countries (
    id INTEGER NOT NULL,
    name VARCHAR2(100) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE cities (
    id INTEGER NOT NULL,
    country_id INTEGER NOT NULL,
    name VARCHAR2(100) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_city_country FOREIGN KEY (country_id) REFERENCES countries (id)
);

CREATE TABLE addresses (
    id INTEGER NOT NULL,
    street VARCHAR2(150) NOT NULL,
    building_number INTEGER, 
    postal_code VARCHAR2(10),
    city_id INTEGER NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_addr_city FOREIGN KEY (city_id) REFERENCES cities (id)
);

CREATE TABLE account_types (
    id INTEGER NOT NULL,
    name VARCHAR2(50) NOT NULL,
    interest_rate NUMBER(5,4) DEFAULT 0, 
    PRIMARY KEY (id)
);

CREATE TABLE branches (
    id INTEGER NOT NULL,
    name VARCHAR2(150) NOT NULL,
    address_id INTEGER NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_branch_addr FOREIGN KEY (address_id) REFERENCES addresses (id)
);

CREATE TABLE employees (
    id INTEGER NOT NULL,
    first_name VARCHAR2(100) NOT NULL,
    last_name VARCHAR2(100) NOT NULL,
    position VARCHAR2(100),
    hire_date DATE,
    branch_id INTEGER,
    PRIMARY KEY (id),
    CONSTRAINT fk_emp_branch FOREIGN KEY (branch_id) REFERENCES branches (id)
);

CREATE TABLE customers (
    id INTEGER NOT NULL,
    first_name VARCHAR2(100) NOT NULL,
    last_name VARCHAR2(100) NOT NULL,
    email VARCHAR2(150),
    phone VARCHAR2(30),
    annual_income NUMBER(15,2),
    join_date DATE,
    customer_tier VARCHAR2(20),
    address_id INTEGER NOT NULL,
    primary_employee_id INTEGER,
    PRIMARY KEY (id),
    CONSTRAINT fk_cust_addr FOREIGN KEY (address_id) REFERENCES addresses (id),
    CONSTRAINT fk_cust_emp FOREIGN KEY (primary_employee_id) REFERENCES employees (id)
);

CREATE TABLE accounts (
    id INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    branch_id INTEGER,
    account_type_id INTEGER NOT NULL,
    account_number VARCHAR2(20) NOT NULL,
    balance NUMBER(15,2) NOT NULL,
    open_date DATE,
    status VARCHAR2(20),
    PRIMARY KEY (id),
    CONSTRAINT fk_acct_cust FOREIGN KEY (customer_id) REFERENCES customers (id),
    CONSTRAINT fk_acct_branch FOREIGN KEY (branch_id) REFERENCES branches (id),
    CONSTRAINT fk_acct_type FOREIGN KEY (account_type_id) REFERENCES account_types (id)
);

CREATE TABLE cards (
    id INTEGER NOT NULL,
    account_id INTEGER NOT NULL,
    card_number VARCHAR2(16),
    expiration_date DATE,
    cvv VARCHAR2(3),
    is_active VARCHAR2(20) DEFAULT 'Active',
    PRIMARY KEY (id),
    CONSTRAINT fk_card_acct FOREIGN KEY (account_id) REFERENCES accounts (id)
);

CREATE TABLE loans (
    id INTEGER NOT NULL,
    customer_id INTEGER NOT NULL,
    approving_employee_id INTEGER,
    loan_amount NUMBER(15,2),
    interest_rate NUMBER(5,2),
    loan_type VARCHAR2(50), 
    term_months INTEGER,
    start_date DATE,
    status VARCHAR2(20),
    PRIMARY KEY (id),
    CONSTRAINT fk_loan_cust FOREIGN KEY (customer_id) REFERENCES customers (id),
    CONSTRAINT fk_loan_emp FOREIGN KEY (approving_employee_id) REFERENCES employees (id)
);

CREATE TABLE transactions (
    id INTEGER NOT NULL,
    from_account_id INTEGER,
    to_account_id INTEGER,
    transaction_date DATE,
    amount NUMBER(15,2),
    transaction_type VARCHAR2(50),
    description VARCHAR2(200),
    PRIMARY KEY (id),
    CONSTRAINT fk_trans_from FOREIGN KEY (from_account_id) REFERENCES accounts (id),
    CONSTRAINT fk_trans_to FOREIGN KEY (to_account_id) REFERENCES accounts (id)
);

CREATE TABLE loan_payments (
    id INTEGER NOT NULL,
    loan_id INTEGER NOT NULL,
    transaction_id INTEGER,
    due_date DATE,
    payment_date DATE,
    amount_due NUMBER(15,2),
    status VARCHAR2(20),
    PRIMARY KEY (id),
    CONSTRAINT fk_pay_loan FOREIGN KEY (loan_id) REFERENCES loans (id),
    CONSTRAINT fk_pay_trans FOREIGN KEY (transaction_id) REFERENCES transactions (id)
);


   