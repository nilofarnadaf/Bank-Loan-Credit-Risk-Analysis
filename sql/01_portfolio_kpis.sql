use bank_loan_db;

-- 1. Overall Portfolio KPIs
SELECT count(id) AS total_application,
    sum(loan_amount) as total_funded_amount,
    sum(total_payment) as total_received,
    round(AVG(int_rate)*100,2) as avg_int_rate_pct,
    round(AVG(dti)*100,2) AS avg_dti_pct
FROM bank_loan;

-- 2. Good vs Bad Loan Analysis
SELECT loan_category,
    COUNT(id) AS total_loans,
    round(COUNT(id)*100.0 / sum(COUNT(id)) OVER(),2) AS pct_share,
    SUM(loan_amount) AS funded_amount,
    SUM(total_payment) AS amount_received
FROM bank_loan
GROUP BY loan_category;

-- 3. Loan Status Analysis
SELECT loan_status,
    COUNT(id) AS total_loans,
    round(COUNT(id)*100.0 / sum(COUNT(id)) OVER(),2) AS pct_share
FROM bank_loan
GROUP BY loan_status;

-- 4. Loan Amount Analysis
SELECT round(AVG(loan_amount),2) as avg_loan_amount FROM bank_loan;

SELECT loan_category, round(AVG(loan_amount),2) as avg_loan_amount 
FROM bank_loan GROUP BY loan_category;

SELECT loan_status,
    COUNT(id) AS total_loans,
    SUM(loan_amount) AS funded_amount,
    SUM(total_payment) AS amount_received
FROM bank_loan
GROUP BY loan_status;

-- 5. Monthly Loan Issuance Trends
SELECT DATE_FORMAT(issue_date, '%Y-%m') AS issue_month,
    COUNT(id) AS total_loans,
    SUM(loan_amount) AS funded_amount,
    SUM(total_payment) AS amount_received,
    round(AVG(int_rate)*100,2) as avg_int_rate_pct,
    round(AVG(loan_amount),2) AS avg_loan_amount
FROM bank_loan
GROUP BY DATE_FORMAT(issue_date, '%Y-%m')
ORDER BY issue_month;

-- 6. Month-to-Date (MTD) vs Previous Month-to-Date (PMTD) Performance
WITH monthly_performance AS (
    SELECT SUM(case WHEN issue_date >= '2021-12-01' AND issue_date <= '2021-12-12' THEN 1 ELSE 0 END) AS mtd_applications,
        SUM(case WHEN issue_date >= '2021-11-01' AND issue_date <= '2021-11-12' THEN 1 ELSE 0 END) AS pmtd_applications,
        sum(case WHEN issue_date >= '2021-12-01' AND issue_date <= '2021-12-12' THEN loan_amount ELSE 0 END) AS mtd_funded_amount,
        sum(case WHEN issue_date >= '2021-11-01' AND issue_date <= '2021-11-12' THEN loan_amount ELSE 0 END) AS pmtd_funded_amount,
        sum(case WHEN issue_date >= '2021-12-01' AND issue_date <= '2021-12-12' THEN total_payment ELSE 0 END) AS mtd_received_amount,
        sum(case WHEN issue_date >= '2021-11-01' AND issue_date <= '2021-11-12' THEN total_payment ELSE 0 END) AS pmtd_received_amount
    FROM bank_loan
)
SELECT mtd_applications,
    pmtd_applications,
    round((mtd_applications - pmtd_applications)*100.0 / NULLIF(pmtd_applications,0),2) AS mtd_vs_pmtd_application_pct,
    mtd_funded_amount,
    pmtd_funded_amount,
    round((mtd_funded_amount - pmtd_funded_amount)*100.0 / NULLIF(pmtd_funded_amount,0),2) AS mtd_vs_pmtd_funded_pct,
    mtd_received_amount,
    pmtd_received_amount,
    round((mtd_received_amount - pmtd_received_amount)*100.0 / NULLIF(pmtd_received_amount,0),2) AS mtd_vs_pmtd_received_pct
FROM monthly_performance;

select DATE_FORMAT(issue_date, '%Y-%m') AS issue_month,
    COUNT(id) AS total_loans,
    SUM(loan_amount) AS funded_amount,
    SUM(total_payment) AS amount_received
from bank_loan
group by DATE_FORMAT(issue_date, '%Y-%m')
order by issue_month;

-- 7. Month-over-Month Loan Performance Analysis
with monthly_data as (
    select DATE_FORMAT(issue_date, '%Y-%m') AS issue_month,
        sum(loan_amount) AS funded_amount,
        sum(total_payment) AS amount_received   
    from bank_loan
    group by DATE_FORMAT(issue_date, '%Y-%m')
    order by issue_month
),
prev_month_data as (
    select issue_month,
        funded_amount,
        lag(funded_amount) over(order by issue_month) as prev_funded_amount,
        amount_received,
        lag(amount_received) over(order by issue_month) as prev_amount_received
    from monthly_data
)

select issue_month,
    funded_amount,
    prev_funded_amount,
    round((funded_amount - prev_funded_amount)*100.0 
    / NULLIF(prev_funded_amount,0),2) AS mom_funded_pct,
    amount_received,
    prev_amount_received,
    round((amount_received - prev_amount_received)*100.0
    /nullif(prev_amount_received,0),2) as mom_received_pct
from prev_month_data;