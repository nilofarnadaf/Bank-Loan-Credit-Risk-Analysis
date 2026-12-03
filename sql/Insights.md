# Bank Loan Credit Risk Analysis – Business Insights

## 1. Project Overview

### Objective

The objective of this project is to analyze a bank's loan portfolio and identify patterns in loan performance, borrower characteristics, and credit risk.

The analysis focuses on understanding:

- Overall loan portfolio performance.
- Good loans versus bad loans.
- Loan default patterns across different borrower segments.
- Factors associated with higher default rates.
- Opportunities to improve lending decisions and credit risk monitoring.

### Tools Used

- **Python:** Data cleaning and preparation using Pandas.
- **MySQL:** Data validation, business analysis, and SQL queries.
- **Power BI:** Interactive dashboard development.

### Dataset Overview

| Metric | Value |
|---|---:|
| Total Records | 38,576 |
| Original Columns | 24 |
| Final Columns | 27 |
| Dataset Period | January–December 2021 |

Three additional analytical columns were created:

- `loan_category`: Classifies loans as Good Loan or Bad Loan.
- `is_default`: Identifies charged-off loans.
- `is_completed`: Identifies loans with a known outcome.

---

## 2. Overall Portfolio Performance

### Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Loan Applications | 38,576 |
| Total Funded Amount | $435.76M |
| Total Amount Received | $473.07M |
| Average Interest Rate | 12.05% |
| Average DTI | 13.33% |
| Fully Paid Loans | 32,145 |
| Charged-Off Loans | 5,333 |
| Current Loans | 1,098 |

### Loan Status Distribution

| Loan Status | Number of Loans | Percentage |
|---|---:|---:|
| Fully Paid | 32,145 | 83.33% |
| Charged Off | 5,333 | 13.82% |
| Current | 1,098 | 2.85% |
| **Total** | **38,576** | **100%** |

### Good Loan vs Bad Loan

| Category | Number of Loans | Percentage |
|---|---:|---:|
| Good Loans | 33,243 | 86.18% |
| Bad Loans | 5,333 | 13.82% |
| **Total** | **38,576** | **100%** |

### Default Rate Calculation

For credit risk analysis, the default rate is calculated using loans with known outcomes.

- Completed Loans = Fully Paid + Charged Off
- Bad Loans = Charged Off

**Formula:**

`Default Rate = (Charged-Off Loans / Completed Loans) × 100`

Overall default rate:

`5,333 / 37,478 × 100 = 14.23%`

Current loans are excluded from this calculation because their final repayment outcome is not yet known.

### Key Insights

1. The bank processed 38,576 loan applications and funded approximately $435.76 million.
2. Good loans represent 86.18% of all applications, while charged-off loans account for 13.82%.
3. Among loans with known outcomes, the default rate is 14.23%.
4. The majority of loans were fully paid, indicating that most borrowers successfully completed repayment.
5. The bank should continue monitoring charged-off loans to identify borrower segments with higher credit risk.

---

## 3. Monthly Loan Performance Analysis

### Key Findings

- Loan applications, funded amounts, and amounts received generally increased during the year.
- March recorded strong month-over-month funded amount growth of 17.15%.
- December recorded the highest month-over-month growth in the reported comparison, with funded amount increasing by 13.04%.
- Amount received increased by 15.84% in December compared with November.
- November showed relatively slower growth in amount received at 1.48%.

### Business Insights

1. The loan portfolio showed overall growth during the year.
2. March and December were strong months for loan funding.
3. November's slower growth in amount received may be worth investigating alongside loan volume and repayment performance.

**Important Note:** Monthly amount received in this analysis is grouped by loan issue month. It represents payments associated with loans originated in that month, not necessarily cash collected during that calendar month.

---

## 4. Risk Segmentation Analysis

The following analyses compare default rates across different borrower and loan characteristics.

**Common methodology:** Default rates are calculated using completed loans only (Fully Paid + Charged Off). Current loans are excluded because their outcomes are not yet known.

### 4.1 Grade and Sub-Grade Analysis

**Objective:** Understand how loan grades relate to credit risk and default rates.

#### Grade-Level Results

| Grade | Completed Loans | Charged Off | Default Rate |
|---|---:|---:|---:|
| A | 9,654 | 552 | 5.72% |
| B | 11,347 | 1,343 | 11.84% |
| C | 7,647 | 1,266 | 16.56% |
| D | 4,966 | 1,072 | 21.59% |
| E | 2,611 | 691 | 26.46% |
| F | 957 | 311 | 32.50% |
| G | 296 | 98 | 33.11% |

#### Key Insights

1. Grade A borrowers have the lowest default rate at 5.72%.
2. Default rates generally increase as loan grades move from A to G.
3. Grade G has the highest default rate at 33.11%, followed by Grade F at 32.50%.
4. Average interest rates also increase across grades, from 7.35% for Grade A to 21.40% for Grade G.
5. Grades B and C contribute substantial loan volumes, making their performance important to overall portfolio risk.

#### Business Recommendations

- Maintain strong credit assessment standards for lower-grade borrowers.
- Monitor Grades E, F, and G more closely.
- Review loan pricing and approval policies for higher-risk grades.
- Use sub-grade analysis to identify more specific risk patterns.

**Sub-Grade Observation:** Default rates generally increase across sub-grades, although some individual sub-grades do not follow a perfectly consistent pattern. Very small groups, such as G3 and G5, should be interpreted cautiously.

---

### 4.2 Loan Term Analysis

**Objective:** Compare default rates between 36-month and 60-month loans.

| Loan Term | Completed Loans | Charged Off | Default Rate | Avg. Interest Rate |
|---|---:|---:|---:|---:|
| 36 Months | 28,237 | 3,023 | 10.71% | 11.03% |
| 60 Months | 9,241 | 2,310 | 25.00% | 14.83% |

#### Key Insights

1. 60-month loans have a 25.00% default rate, compared with 10.71% for 36-month loans.
2. The default rate for 60-month loans is approximately 2.3 times higher.
3. Longer-term loans also have a higher average interest rate.
4. Most completed loans in the portfolio are 36-month loans.

#### Business Recommendations

- Apply additional risk assessment to borrowers requesting longer loan terms.
- Monitor repayment performance of 60-month loans.
- Consider borrower income, DTI, and credit grade when evaluating longer repayment periods.

---

### 4.3 Loan Purpose Analysis

**Objective:** Identify which loan purposes have higher default rates and contribute significantly to the portfolio.

| Loan Purpose | Completed Loans | Charged Off | Default Rate |
|---|---:|---:|---:|
| Small Business | 1,703 | 455 | 26.72% |
| House | 352 | 57 | 16.19% |
| Educational | 315 | 50 | 15.87% |
| Other | 3,704 | 587 | 15.85% |
| Medical | 655 | 100 | 15.27% |
| Debt Consolidation | 17,647 | 2,651 | 15.02% |
| Moving | 552 | 84 | 15.22% |
| Vacation | 348 | 50 | 14.37% |
| Home Improvement | 2,782 | 327 | 11.75% |
| Car | 1,448 | 155 | 10.70% |
| Credit Card | 4,897 | 508 | 10.37% |
| Major Purchase | 2,075 | 206 | 9.93% |
| Wedding | 907 | 86 | 9.48% |
| Renewable Energy | 93 | 17 | 18.28% |

#### Key Insights

1. Small business loans have the highest default rate at 26.72%.
2. Debt consolidation represents the largest loan-purpose segment, with 17,647 completed loans.
3. Debt consolidation also contributes the highest number of charged-off loans at 2,651.
4. Wedding loans have the lowest default rate at 9.48%.
5. Renewable energy loans have a relatively high default rate, but the sample size is small.

#### Business Recommendations

- Review underwriting criteria for small business loans.
- Monitor debt consolidation loans because of their significant contribution to portfolio volume and charged-off loans.
- Consider borrower income, employment, and repayment capacity when assessing different loan purposes.
- Avoid making strong conclusions about categories with small sample sizes.

---

### 4.4 Debt-to-Income (DTI) Analysis

**Objective:** Understand the relationship between borrower debt obligations and loan default risk.

| DTI Segment | Completed Loans | Charged Off | Default Rate |
|---|---:|---:|---:|
| Very Low | 4,860 | 587 | 12.08% |
| Low | 7,626 | 945 | 12.39% |
| Moderate | 9,386 | 1,335 | 14.22% |
| High | 8,598 | 1,329 | 15.46% |
| Very High | 7,008 | 1,137 | 16.22% |

#### Key Insights

1. Default rates generally increase as DTI increases.
2. Very Low DTI borrowers have a 12.08% default rate.
3. Very High DTI borrowers have the highest default rate at 16.22%.
4. The difference between the highest and lowest DTI segments is 4.14 percentage points.
5. Average annual income decreases as DTI increases across these segments.

#### Business Recommendations

- Apply additional affordability checks to borrowers with high DTI.
- Evaluate existing debt obligations before approving new loans.
- Consider DTI together with income, loan amount, and credit grade.
- Monitor borrowers with very high DTI for potential repayment difficulties.

---

### 4.5 Annual Income Analysis

**Objective:** Evaluate how borrower income levels relate to loan default rates.

| Income Segment | Completed Loans | Charged Off | Default Rate |
|---|---:|---:|---:|
| Very Low | 2,031 | 370 | 18.22% |
| Low-Middle | 11,602 | 1,874 | 16.15% |
| Middle | 11,669 | 1,678 | 14.38% |
| Upper-Middle | 6,249 | 774 | 12.39% |
| High | 5,927 | 637 | 10.75% |

#### Key Insights

1. Very Low income borrowers have the highest default rate at 18.22%.
2. High income borrowers have the lowest default rate at 10.75%.
3. Default rates generally decrease as annual income increases.
4. Higher-income borrowers have higher average loan amounts.
5. The findings suggest that income and repayment capacity are important dimensions for credit risk assessment.

#### Business Recommendations

- Evaluate loan affordability relative to borrower income.
- Apply appropriate income verification procedures.
- Review high loan amounts requested by lower-income borrowers.
- Combine income analysis with DTI and existing credit obligations.

---

### 4.6 Interest Rate Analysis

**Objective:** Analyze how interest rate segments are associated with loan defaults.

| Interest Rate Segment | Completed Loans | Charged Off | Default Rate |
|---|---:|---:|---:|
| Very Low | 7,669 | 387 | 5.05% |
| Low | 12,295 | 1,385 | 11.26% |
| Moderate | 12,142 | 2,041 | 16.81% |
| High | 4,614 | 1,231 | 26.68% |
| Very High | 758 | 289 | 38.13% |

#### Key Insights

1. Very High interest rate loans have the highest default rate at 38.13%.
2. Very Low interest rate loans have the lowest default rate at 5.05%.
3. Default rates increase across the interest rate segments.
4. The Very High interest rate segment has a substantially higher default rate than the Very Low segment.
5. Average loan amounts are also higher in the higher interest rate segments.

#### Business Recommendations

- Monitor borrowers in high-interest-rate segments closely.
- Review the relationship between interest rate assignment and borrower credit profiles.
- Consider affordability and repayment capacity when pricing loans.
- Use interest rate as one risk indicator alongside credit grade, DTI, and income.

**Important Note:** This analysis identifies an association, not proof that higher interest rates cause defaults. Interest rates may also reflect the borrower's underlying credit risk.

---

### 4.7 Employment Length Analysis

**Objective:** Understand whether employment history is associated with loan default risk.

| Employment Length | Completed Loans | Charged Off | Default Rate |
|---|---:|---:|---:|
| Less than 1 Year | 4,500 | 631 | 14.02% |
| 1 Year | 3,158 | 445 | 14.09% |
| 2 Years | 4,285 | 561 | 13.09% |
| 3 Years | 4,005 | 548 | 13.68% |
| 4 Years | 3,334 | 454 | 13.62% |
| 5 Years | 3,185 | 449 | 14.10% |
| 6 Years | 2,167 | 306 | 14.12% |
| 7 Years | 1,710 | 262 | 15.32% |
| 8 Years | 1,432 | 200 | 13.97% |
| 9 Years | 1,223 | 155 | 12.67% |
| 10+ Years | 8,479 | 1,322 | 15.59% |

#### Key Insights

1. Default rates vary across employment-length segments.
2. Borrowers with 10+ years of employment have the highest default rate at 15.59%.
3. Borrowers with 9 years of employment have the lowest default rate at 12.67%.
4. There is no consistent pattern showing that longer employment automatically results in lower default risk.
5. The 10+ years segment contains the largest number of completed loans.

#### Business Recommendations

- Do not use employment length as the only indicator of borrower reliability.
- Combine employment history with income stability, DTI, and credit grade.
- Investigate other borrower characteristics that may explain differences between employment segments.

---

### 4.8 Home Ownership Analysis

**Objective:** Compare loan default rates across borrower home ownership categories.

| Home Ownership | Completed Loans | Charged Off | Default Rate |
|---|---:|---:|---:|
| RENT | 18,029 | 2,687 | 14.90% |
| MORTGAGE | 16,581 | 2,231 | 13.46% |
| OWN | 2,767 | 397 | 14.35% |
| OTHER | 98 | 18 | 18.37% |
| NONE | 3 | 0 | 0.00% |

#### Key Insights

1. RENT borrowers have a 14.90% default rate.
2. MORTGAGE borrowers have a lower default rate of 13.46%.
3. OWN borrowers have a default rate of 14.35%.
4. The difference between RENT and MORTGAGE is relatively small.
5. OTHER and NONE have very small sample sizes, so their results should not be treated as reliable indicators of broader borrower risk.

#### Business Recommendations

- Consider home ownership as one supporting variable in credit risk assessment.
- Evaluate income, DTI, and credit history alongside home ownership.
- Avoid making lending decisions based only on home ownership category.

---

### 4.9 Loan Amount Analysis

**Objective:** Understand how loan size is associated with default risk.

| Loan Amount Segment | Completed Loans | Charged Off | Default Rate |
|---|---:|---:|---:|
| Extra Large | 5,713 | 1,058 | 18.52% |
| Medium | 11,650 | 1,481 | 12.71% |
| Small | 7,067 | 917 | 12.98% |
| Large | 8,482 | 1,111 | 13.10% |
| Very Large | 4,566 | 766 | 16.78% |

#### Key Insights

1. Extra Large loans have the highest default rate at 18.52%.
2. Medium loans have the lowest default rate at 12.71%.
3. Very Large loans also show elevated default risk at 16.78%.
4. The results suggest that larger loan amounts are associated with higher default rates in the largest loan-size segments.
5. Medium loans contribute the largest number of completed loans.

#### Business Recommendations

- Apply additional affordability checks to borrowers requesting very large loans.
- Evaluate loan amount relative to annual income and DTI.
- Monitor large-loan segments for repayment performance.
- Avoid assuming that loan size alone determines default risk.

---

### 4.10 State-Wise Credit Risk Analysis

**Objective:** Identify geographical differences in loan default rates and understand which states contribute significantly to the portfolio.

**Methodology:**

- Grouped loans by borrower state.
- Calculated default rates using completed loans only.
- Included states with more than 100 completed loans.
- Ranked states by default rate in descending order.

#### Key Results

| State | Completed Loans | Charged Off | Default Rate |
|---|---:|---:|---:|
| Nevada (NV) | 464 | 101 | 21.77% |
| Florida (FL) | 2,691 | 479 | 17.80% |
| Hawaii (HI) | 162 | 28 | 17.28% |
| New Mexico (NM) | 179 | 29 | 16.20% |
| Oregon (OR) | 420 | 68 | 16.19% |
| Missouri (MO) | 645 | 104 | 16.12% |
| Georgia (GA) | 1,317 | 207 | 15.72% |
| California (CA) | 6,751 | 1,057 | 15.66% |
| Maryland (MD) | 1,002 | 155 | 15.47% |
| New Jersey (NJ) | 1,765 | 273 | 15.47% |
| Washington (WA) | 783 | 118 | 15.07% |
| Pennsylvania (PA) | 1,436 | 169 | 11.77% |
| Texas (TX) | 2,597 | 301 | 11.59% |
| District of Columbia (DC) | 211 | 15 | 7.11% |

#### Key Insights

1. Nevada has the highest default rate at 21.77% among the states meeting the sample-size threshold.
2. Florida has the second-highest default rate at 17.80%.
3. California contributes the largest number of charged-off loans, with 1,057 defaults.
4. California also has the largest completed-loan volume, with 6,751 loans, and the highest funded amount among the listed states at approximately $78.48 million.
5. Texas and Pennsylvania have comparatively lower default rates at 11.59% and 11.77%, respectively.
6. District of Columbia has the lowest default rate at 7.11% among the included states.

#### Business Recommendations

- Investigate borrower characteristics in Nevada and Florida to understand their elevated default rates.
- Monitor California closely because of its large loan portfolio and high number of charged-off loans.
- Compare state-level income, DTI, loan grades, and loan purposes before making geographical lending-policy changes.
- Continue monitoring state-level performance as additional loan outcomes become available.

**Important Note:** State-level differences indicate historical associations, not proof that location causes defaults. Nevada's sample is smaller than California's and Florida's, so its higher default rate should be interpreted with appropriate caution.

---

## 5. Overall Business Findings

The analysis identifies several important patterns across the bank's loan portfolio.

| Analysis Area | Key Finding |
|---|---|
| Overall Portfolio | 14.23% default rate among completed loans |
| Loan Grade | Grade G has the highest default rate at 33.11% |
| Loan Term | 60-month loans have a 25.00% default rate |
| Loan Purpose | Small business loans have the highest default rate at 26.72% |
| DTI | Very High DTI segment has a 16.22% default rate |
| Annual Income | Very Low income segment has an 18.22% default rate |
| Interest Rate | Very High interest rate segment has a 38.13% default rate |
| Employment Length | No consistent relationship with default rates |
| Home Ownership | RENT has a slightly higher default rate than MORTGAGE |
| Loan Amount | Extra Large loans have the highest default rate at 18.52% |
| State | Nevada has the highest default rate among states with more than 100 completed loans |

---

## 6. Business Recommendations

Based on the analysis, the following actions could help improve credit risk monitoring and lending decisions.

### 1. Strengthen Credit Risk Assessment

Give additional attention to higher-risk credit grades, particularly Grades E, F, and G.

### 2. Review Long-Term Loan Applications

Evaluate repayment capacity carefully for 60-month loans because this segment has a higher observed default rate.

### 3. Monitor Small Business Loans

Review underwriting criteria and borrower financial information for small business loans.

### 4. Assess Borrower Affordability

Use annual income, DTI, and loan amount together to evaluate repayment capacity.

### 5. Monitor High-Interest-Rate Segments

Investigate the borrower profiles and credit characteristics associated with high-interest-rate loans.

### 6. Monitor Geographical Risk

Review states with elevated default rates while considering their loan volumes and sample sizes.

### 7. Use Multiple Risk Indicators

Avoid making lending decisions based on a single factor. Combine credit grade, income, DTI, loan purpose, loan term, and employment information.

---

## 7. Conclusion

This project analyzed 38,576 loan records to understand portfolio performance and identify borrower and loan segments associated with higher credit risk.

The bank funded approximately $435.76 million and received approximately $473.07 million in payments associated with the analyzed loans. The overall default rate among loans with known outcomes was 14.23%.

The analysis found higher default rates among lower credit grades, longer-term loans, small business loans, higher-DTI borrowers, lower-income borrowers, and higher-interest-rate segments. Geographical differences were also observed, with Nevada recording the highest default rate among states with more than 100 completed loans.

These findings can help the bank identify areas that may require closer monitoring, improve borrower risk assessment, and support more informed lending decisions.

The next step is to develop an interactive Power BI dashboard to present portfolio KPIs, loan performance trends, and credit risk segmentation in a clear and actionable format.

---

## 8. Analytical Limitations

- This analysis is based on historical loan data from 2021.
- The findings show associations and patterns, not causal relationships.
- Current loans are excluded from default-rate calculations because their final outcomes are unknown.
- Some segments have relatively small sample sizes, which may make their default rates less stable.
- The analysis does not include a predictive credit-risk model.
- Loan amount received is grouped by loan issue date and should not be interpreted as cash collected in that specific calendar month.

**Final Note:** This project is an exploratory business and credit risk analysis intended to support portfolio monitoring and decision-making. It does not independently determine whether a loan should be approved or rejected.
