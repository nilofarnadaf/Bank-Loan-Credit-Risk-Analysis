USE bank_loan_db;

-- =====================================================
-- 02. RISK SEGMENTATION ANALYSIS
-- Objective: Identify loan and borrower characteristics
-- associated with higher credit default risk.
-- Default Rate = Charged Off / Completed Loans * 100
-- =====================================================

-- 1. Loan Grade & Sub-Grade Risk Analysis
SELECT grade,
        COUNT(id) AS total_loans,
        sum(is_completed) as completed_loans,
        SUM(is_default) AS charged_off_loans,
        ROUND(sum(is_default)*100.0 / 
        nullif(sum(is_completed),0),2) AS default_rate_pct,
        round(avg(int_rate)*100,2) as avg_int_rate_pct,
        sum(loan_amount) as total_loan_amount,
        sum(total_payment) as total_received_amount
from bank_loan
GROUP BY grade
order by grade;

select sub_grade,
    COUNT(id) AS total_loans,
    sum(is_completed) as completed_loans,
    sum(is_default) as charged_off_loans,
    round(sum(is_default) *100.0 / 
    nullif(sum(is_completed),0),2) as default_rate_pct,
    round(avg(int_rate)*100,2) as avg_int_rate_pct
from bank_loan
group by sub_grade
order by sub_grade;

-- 2. Loan Term Risk Analysis
select term,
    COUNT(id) AS total_loans,
    sum(is_completed) as completed_loans,
    sum(is_default) as charged_off_loans,
    round(sum(is_default) *100.0 / 
    nullif(sum(is_completed),0),2) as default_rate_pct,
    round(avg(int_rate)*100,2) as avg_int_rate_pct
from bank_loan
group by term
order by term;

-- 3. Loan Purpose Risk Analysis
select purpose,
    COUNT(id) AS total_loans,
    sum(is_completed) as completed_loans,
    sum(is_default) as charged_off_loans,
    round(sum(is_default) *100.0 / 
    nullif(sum(is_completed),0),2) as default_rate_pct,
    round(sum(loan_amount),2) as total_loan_amount,
    round(avg(loan_amount),2) as avg_loan_amount
from bank_loan
group by purpose
order by purpose;

-- 4. DTI Segmentation Analysis

select
        case
            when dti < 0.05 then 'Very Low'
            when dti >= 0.05 and dti < 0.10 then 'Low'
            when dti >= 0.10 and dti < 0.15 then 'Moderate'
            when dti >= 0.15 and dti < 0.20 then 'High'
        else 'Very High'
    end as dti_segment,
    COUNT(id) AS total_loans,
    sum(is_completed) as completed_loans,
    sum(is_default) as charged_off_loans,
    round(sum(is_default)*100.0 / 
    nullif(sum(is_completed),0),2) as default_rate_pct,
    round(avg(annual_income),2) as avg_annual_income,
    round(avg(loan_amount),2) as avg_loan_amount
from bank_loan
where dti is not null
group by dti_segment
order by CASE dti_segment
    WHEN 'Very Low' THEN 0 WHEN 'Low' THEN 1
    WHEN 'Moderate' THEN 2 WHEN 'High' THEN 3
    else 4
END;

-- 5. Annual Income Segmentation Analysis
select
    case
        when annual_income <25000 then 'Very Low'
        when annual_income >=25000 AND annual_income <50000 then 'Low-Middle Income'
        when annual_income >=50000 AND annual_income <75000 then 'Middle-Income'
        when annual_income >=75000 AND annual_income <100000 then 'Upper-Middle Income'
        else 'High Income'
    end as income_segment,
    COUNT(id) AS total_loans,
    sum(is_completed) as completed_loans,
    sum(is_default) as charged_off_loans,
    round(sum(is_default)*100.0 / 
    nullif(sum(is_completed),0),2) as default_rate_pct,
    round(avg(dti)*100.0,2) as avg_dti_pct,
    round(avg(loan_amount),2) as avg_loan_amount
from bank_loan
where annual_income is not null
group by income_segment
order by CASE income_segment
    WHEN 'Very Low' THEN 0 WHEN 'Low-Middle Income' THEN 1
    WHEN 'Middle-Income' THEN 2 WHEN 'Upper-Middle Income' THEN 3
    else 4
END;;

-- 6. Interest Rate Risk Analysis
select
    case
        when int_rate < 0.08 then 'Very Low'
        when int_rate >= 0.08 and int_rate < 0.12 then 'Low'
        when int_rate >= 0.12 and int_rate < 0.16 then 'Moderate'
        when int_rate >= 0.16 and int_rate < 0.20 then 'High'
        else 'Very High'
    end as int_rate_segment,
    COUNT(id) AS total_loans,
    sum(is_completed) as completed_loans,
    sum(is_default) as charged_off_loans,
    round(sum(is_default)*100.0 / 
    nullif(sum(is_completed),0),2) as default_rate_pct,
    round(avg(loan_amount),2) as avg_loan_amount,
    round(avg(dti)*100.0,2) as avg_dti_pct
from bank_loan
where int_rate is not null
group by int_rate_segment
order by CASE int_rate_segment
    WHEN 'Very Low' THEN 0 WHEN 'Low' THEN 1
    WHEN 'Moderate' THEN 2 WHEN 'High' THEN 3
    else 4
END;

-- 7. Employment Length Risk Analysis
SELECT emp_length,
    COUNT(id) AS total_loans,
    sum(is_completed) as completed_loans,
    sum(is_default) as charged_off_loans,
    round(sum(is_default)*100.0 / 
    nullif(sum(is_completed),0),2) as default_rate_pct,
    ROUND(avg(annual_income),2) as avg_annual_income,
    ROUND(avg(loan_amount),2) as avg_loan_amount
from bank_loan
GROUP BY emp_length
ORDER BY CASE emp_length
    WHEN '< 1 year' THEN 0 WHEN '1 year' THEN 1
    WHEN '2 years' THEN 2 WHEN '3 years' THEN 3
    WHEN '4 years' THEN 4 WHEN '5 years' THEN 5
    WHEN '6 years' THEN 6 WHEN '7 years' THEN 7
    WHEN '8 years' THEN 8 WHEN '9 years' THEN 9
    WHEN '10+ years' THEN 10
END;
-- 8. Home Ownership Risk Analysis
select home_ownership,
    COUNT(id) AS total_loans,
    sum(is_completed) as completed_loans,
    sum(is_default) as charged_off_loans,
    round(sum(is_default)*100.0 / 
    nullif(sum(is_completed),0),2) as default_rate_pct,
    round(avg(annual_income),2) as avg_annual_income,
    round(avg(dti)*100.0,2) as avg_dti_pct,
    round(avg(loan_amount),2) as avg_loan_amt
from bank_loan
group by home_ownership;

-- 9. Loan Amount Segmentation Analysis
select
    CASE 
        WHEN loan_amount < 5000 THEN 'Small'
        WHEN loan_amount >= 5000 and loan_amount < 10000 THEN 'Medium'
        WHEN loan_amount >= 10000 and loan_amount < 15000 THEN 'Large'
        WHEN loan_amount >= 15000 and loan_amount < 20000 THEN 'Very Large'
        ELSE 'Extra Large'
    END AS loan_amt_segment,
    COUNT(id) AS total_loans,
    sum(is_completed) as completed_loans,
    sum(is_default) as charged_off_loans,
    round(sum(is_default)*100.0 / 
    nullif(sum(is_completed),0),2) as default_rate_pct,
    round(sum(loan_amount),2) as funded_amount,
    round(avg(int_rate)*100.0,2) as avg_int_rate_pct
from bank_loan
group by loan_amt_segment
order by CASE loan_amt_segment
    WHEN 'Small' THEN 0 WHEN 'Medium' THEN 1
    WHEN 'Large' THEN 2 WHEN 'Very Large' THEN 3
    else 4
END;

-- 10. State-wise Risk Analysis
select address_state,COUNT(id) AS total_loans,
    sum(is_completed) as completed_loans,
    sum(is_default) as charged_off_loans,
    round(sum(is_default)*100.0 / 
    nullif(sum(is_completed),0),2) as default_rate_pct,
    round(sum(loan_amount),2) as funded_amount,
    round(sum(total_payment),2) as amount_received
from bank_loan
GROUP BY address_state
HAVING sum(is_completed) >100
ORDER BY default_rate_pct desc;