# HR Employee Attrition Analysis (SQL)

Analyzed 1,470 employee records in MySQL to find which employees leave and why.
Overall attrition: **16.1%** (237 employees left).

**Tools:** MySQL 8, MySQL Workbench
**Dataset:** IBM HR Analytics Employee Attrition (fictional sample data)

## Key Findings
- Overtime workers left at **30.5%** vs 10.4% for others
- Lowest-paid quarter left at **29.3%**, the other three quarters at 10% to 14%
- First-year employees left at **34.9%** vs 8.1% after 11+ years
- Sales Representatives had the highest role attrition at **39.8%**
- Overtime plus lowest pay: **58.5%** left
- Employees with 3 of 5 risk factors left at **43.7%** vs 6.1% with none

## 20 Business Questions and Insights

| # | Topic | Question | Insight |
|---|-------|----------|---------|
| 1 | Overview | How many employees left? | 237 of 1,470 left (16.1%) |
| 2 | Overview | Workforce split by department? | R&D 65.4%, Sales 30.3%, HR 4.3% |
| 3 | Where we lose people | Which department has highest attrition? | Sales 20.6%, R&D 13.8% |
| 4 | Where we lose people | Which job roles leave most? | Sales Representative 39.8%, Lab Technician 23.9% |
| 5 | Work conditions | Does overtime matter? | 30.5% vs 10.4% |
| 6 | Work conditions | Does business travel matter? | Frequent 24.9% vs none 8.0% |
| 7 | Work conditions | Does job satisfaction matter? | 22.8% (low) to 11.3% (high) |
| 8 | Work conditions | Does work-life balance matter? | Worst balance 31.3% (small group of 80) |
| 9 | Work conditions | Does distance from home matter? | 13.8% (1-5 km) to 22.1% (21+ km) |
| 10 | Pay and rewards | Does low pay drive attrition? | Lowest quarter 29.3% |
| 11 | Pay and rewards | Do stock options help? | None 24.4% vs 7.6% to 9.4% (levels 1-2) |
| 12 | Pay and rewards | Average pay by department? | Sales 6,959, R&D 6,281 |
| 13 | Pay and rewards | How do leavers differ from stayers? | Earn 4,787 vs 6,833, younger, shorter service |
| 14 | Profile and career | Do new employees leave more? | 0-1 yrs 34.9% vs 11+ yrs 8.1% |
| 15 | Profile and career | Which age group leaves most? | Ages 18-25 35.8% |
| 16 | Profile and career | Does marital status matter? | Single 25.5% vs married 12.5% |
| 17 | Profile and career | Does time since promotion matter? | No clear pattern |
| 18 | Profile and career | Pay and attrition by gender? | Small differences (14.8% women, 17.0% men) |
| 19 | Highest risk | Riskiest overtime and pay mix? | Overtime + lowest pay: 58.5% |
| 20 | Highest risk | How do risk factors add up? | 6.1% (0 factors) to 43.7% (3 factors) |

## Recommendations
- Review overtime for low-paid and first-year employees
- Check pay for the lowest income quarter
- Improve onboarding in the first year, especially for Sales Representatives
- Look at travel load for frequent travellers

## SQL Skills Used
- Data cleaning: renamed columns, added group columns with `CASE`
- `GROUP BY`, `HAVING`, `ORDER BY`
- Aggregates: `COUNT`, `SUM`, `AVG`, `ROUND`
- `CASE` for age, income, tenure and distance groups
- Subquery for percentage of workforce

## Project Files
- `1.data_set` : raw CSV
- `2.sql_queries` : setup script and 20 queries
- `3.screenshots` : query outputs

## How to Run
1. Import the CSV into MySQL as table `employees` (database `hr_db`)
2. Run the setup script to rename columns and add the group columns
3. Run the 20 queries one by one

## Notes
- Results show association, not cause
- Some groups are small (for example risk score 4 and 5), so treat them with care
- Dataset is fictional, created by IBM for practice
