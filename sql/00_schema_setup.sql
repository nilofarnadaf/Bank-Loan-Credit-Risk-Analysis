CREATE DATABASE IF NOT EXISTS bank_loan_db;

USE bank_loan_db;

DROP TABLE IF EXISTS bank_loan;

CREATE TABLE bank_loan (
    id INT PRIMARY KEY,
    address_state VARCHAR(10),
    application_type VARCHAR(50),
    emp_length VARCHAR(50),
    emp_title VARCHAR(150),
    grade VARCHAR(5),
    home_ownership VARCHAR(50),
    issue_date DATE,
    last_credit_pull_date DATE,
    last_payment_date DATE,
    loan_status VARCHAR(50),
    next_payment_date DATE,
    member_id INT,
    purpose VARCHAR(100),
    sub_grade VARCHAR(10),
    term VARCHAR(20),
    verification_status VARCHAR(50),
    annual_income DECIMAL(15, 2),
    dti DECIMAL(10, 4),
    installment DECIMAL(10, 2),
    int_rate DECIMAL(10, 4),
    loan_amount INT,
    total_acc INT,
    total_payment INT,
    loan_category VARCHAR(20),
    is_default TINYINT,
    is_completed TINYINT
);

SELECT count(*) from bank_loan;
