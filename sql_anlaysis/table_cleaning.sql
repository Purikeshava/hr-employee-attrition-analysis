## SET-UP
USE hr_db;
show tables;
select * from `wa_fn-usec_-hr-employee-attrition`;
## CLEANING
rename table `wa_fn-usec_-hr-employee-attrition` to employees;
ALTER TABLE employees RENAME COLUMN `ï»¿Age` TO Age;
select * from employees;
#Check the row count
SELECT COUNT(*) AS total_rows FROM employees;

## RENAMING COLUMNS 
ALTER TABLE employees
    RENAME COLUMN EmployeeNumber  TO employee_number,
    RENAME COLUMN Age          TO age,
    RENAME COLUMN Gender    TO gender,
    RENAME COLUMN MaritalStatus TO marital_status,
    RENAME COLUMN Department TO department,
    RENAME COLUMN JobRole    TO job_role,
    RENAME COLUMN JobLevel    TO job_level,
    RENAME COLUMN BusinessTravel TO business_travel,
    RENAME COLUMN OverTime  TO overtime,
    RENAME COLUMN DistanceFromHome TO distance_from_home,
    RENAME COLUMN MonthlyIncome  TO monthly_income,
    RENAME COLUMN TotalWorkingYears TO total_working_years,
    RENAME COLUMN YearsAtCompany TO years_at_company,
    RENAME COLUMN YearsSinceLastPromotion TO years_since_promotion,
    RENAME COLUMN JobSatisfaction TO job_satisfaction,
    RENAME COLUMN WorkLifeBalance  TO work_life_balance,
    RENAME COLUMN EnvironmentSatisfaction TO environment_satisfaction,
    RENAME COLUMN StockOptionLevel TO stock_option_level,
    RENAME COLUMN Attrition TO attrition;
SELECT * FROM employees;

##Add the new empty columns
ALTER TABLE employees
    ADD COLUMN age_group    VARCHAR(10),
    ADD COLUMN income_band  VARCHAR(15),
    ADD COLUMN tenure_group VARCHAR(10),
    ADD COLUMN left_flag    TINYINT,
    ADD COLUMN risk_factors TINYINT;
    #Fill them using CASE
--  Age group
UPDATE employees
SET age_group = CASE WHEN age <= 25 THEN '18-25'
                     WHEN age <= 30 THEN '26-30'
                     WHEN age <= 40 THEN '31-40'
                     WHEN age <= 50 THEN '41-50'
                     ELSE '51+' END;

--  Income band (cut-offs are the 25th, 50th and 75th percentiles of monthly income)
UPDATE employees
SET income_band = CASE WHEN monthly_income <= 2911 THEN 'Q1 (lowest)'
                       WHEN monthly_income <= 4919 THEN 'Q2'
                       WHEN monthly_income <= 8379 THEN 'Q3'
                       ELSE 'Q4 (highest)' END;

-- Tenure group
UPDATE employees
SET tenure_group = CASE WHEN years_at_company <= 1  THEN '0-1 yrs'
                        WHEN years_at_company <= 3  THEN '2-3 yrs'
                        WHEN years_at_company <= 5  THEN '4-5 yrs'
                        WHEN years_at_company <= 10 THEN '6-10 yrs'
                        ELSE '11+ yrs' END;

-- Left flag (1 = left, 0 = stayed)
UPDATE employees
SET left_flag = CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END;

--  Risk factors (run after 4b, it uses income_band)
UPDATE employees
SET risk_factors = (overtime = 'Yes')
                 + (income_band = 'Q1 (lowest)')
                 + (years_at_company <= 1)
                 + (marital_status = 'Single')
                 + (business_travel = 'Travel_Frequently');
# checking
SELECT * FROM employees;
DESCRIBE employees;
SELECT COUNT(*) FROM employees;        
SELECT overtime, COUNT(*) AS employees, SUM(left_flag) AS leavers
FROM employees GROUP BY overtime;    -- No: 1054 / 110, Yes: 416 / 127    


