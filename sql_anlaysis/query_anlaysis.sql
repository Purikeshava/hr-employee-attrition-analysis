USE hr_db;


-- TOPIC 1: COMPANY OVERVIEW


-- Q1. How many employees do we have, and how many left?
-- Insight: 237 of 1,470 employees left, an attrition rate of 16.1%
SELECT COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees;

-- Q2. How is the workforce split across departments?
-- Insight: R&D is 65.4% of staff, Sales 30.3%, HR 4.3%
SELECT department, COUNT(*) AS employees,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM employees), 1) AS pct_of_workforce
FROM employees GROUP BY department ORDER BY employees DESC;


-- TOPIC 2: WHERE ARE WE LOSING PEOPLE?


-- Q3. Which department has the highest attrition?
-- Insight: Sales is highest at 20.6%, R&D lowest at 13.8%
SELECT department, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY department ORDER BY attrition_pct DESC;

-- Q4. Which job roles have the highest attrition?
-- Insight: Sales Representative has 39.8%, far above all other roles
--          Laboratory Technician 23.9%, HR 23.1%, Research Director 2.5%
SELECT job_role, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY job_role ORDER BY attrition_pct DESC;


-- TOPIC 3: WORK CONDITIONS


-- Q5. Does overtime affect attrition?
-- Insight: Overtime workers left at 30.5% vs 10.4% (about 3x higher)
SELECT overtime, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY overtime ORDER BY attrition_pct DESC;

-- Q6. Does business travel affect attrition?
-- Insight: Frequent travellers left at 24.9% vs 8.0% for non-travellers
SELECT business_travel, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY business_travel ORDER BY attrition_pct DESC;

-- Q7. Are unhappy employees more likely to leave? (1 = low, 4 = high)
-- Insight: Attrition falls from 22.8% (satisfaction 1) to 11.3% (satisfaction 4)
SELECT job_satisfaction, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY job_satisfaction ORDER BY job_satisfaction;

-- Q8. Does work-life balance matter? (1 = bad, 4 = best)
-- Insight: Worst balance left at 31.3% vs 14.2% for level 3
--          (only 80 people at level 1, and level 4 is not lower: trend not clean)
SELECT work_life_balance, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY work_life_balance ORDER BY work_life_balance;

-- Q9. Do employees who live far away leave more?
-- Insight: Attrition rises with distance, from 13.8% (1-5 km) to 22.1% (21+ km)
SELECT CASE WHEN distance_from_home <= 5  THEN '1-5 km'
            WHEN distance_from_home <= 10 THEN '6-10 km'
            WHEN distance_from_home <= 20 THEN '11-20 km'
            ELSE '21+ km' END AS distance_group,
       COUNT(*) AS employees,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY 1 ORDER BY MIN(distance_from_home);


-- TOPIC 4: PAY AND REWARDS


-- Q10. Does low pay drive people out?
-- Insight: Lowest income quarter left at 29.3%, other three quarters 10% to 14%
SELECT income_band, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY income_band ORDER BY income_band;

-- Q11. Do stock options help keep employees?
-- Insight: No options 24.4% vs 9.4% (level 1) and 7.6% (level 2)
--          Level 3 is 17.6% but only 85 employees, so not a clear trend
SELECT stock_option_level, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY stock_option_level ORDER BY stock_option_level;

-- Q12. What is the average pay by department?
-- Insight: Sales pays most (6,959), R&D least (6,281), yet R&D has the lowest
--          attrition, so pay is not the only reason people stay
SELECT department, COUNT(*) AS employees,
       ROUND(AVG(monthly_income), 0) AS avg_income,
       MIN(monthly_income) AS min_income, MAX(monthly_income) AS max_income
FROM employees GROUP BY department ORDER BY avg_income DESC;

-- Q13. How do leavers differ from stayers?
-- Insight: Leavers earn 4,787 vs 6,833, are younger (33.6 vs 37.6 years)
--          and have shorter service (5.1 vs 7.4 years)
SELECT attrition, COUNT(*) AS employees,
       ROUND(AVG(monthly_income), 0) AS avg_income,
       ROUND(AVG(age), 1) AS avg_age,
       ROUND(AVG(years_at_company), 1) AS avg_years_at_company
FROM employees GROUP BY attrition;


-- TOPIC 5: EMPLOYEE PROFILE AND CAREER


-- Q14. Do new employees leave more?
-- Insight: 0-1 years left at 34.9% vs 8.1% for 11+ years (first year is riskiest)
SELECT tenure_group, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY tenure_group ORDER BY MIN(years_at_company);

-- Q15. Which age group leaves most?
-- Insight: Ages 18-25 left at 35.8%, ages 26-30 at 21.3%, after 30 about 11% to 14%
SELECT age_group, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY age_group ORDER BY MIN(age);

-- Q16. Does marital status matter?
-- Insight: Single employees left at 25.5%, double the married (12.5%) and
--          divorced (10.1%) rates
SELECT marital_status, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY marital_status ORDER BY attrition_pct DESC;

-- Q17. Does time since last promotion affect attrition?
-- Insight: No clear pattern (18.9% at 0 yrs, 10.1% at 3-5 yrs, 16.3% at 6+ yrs)
SELECT CASE WHEN years_since_promotion = 0  THEN '0 yrs'
            WHEN years_since_promotion <= 2 THEN '1-2 yrs'
            WHEN years_since_promotion <= 5 THEN '3-5 yrs'
            ELSE '6+ yrs' END AS since_promotion,
       COUNT(*) AS employees,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY 1 ORDER BY MIN(years_since_promotion);

-- Q18. How do men and women compare on pay and attrition?
-- Insight: Women avg 6,687 vs men 6,381; attrition 14.8% vs 17.0% (small differences)
SELECT gender, COUNT(*) AS employees,
       ROUND(AVG(monthly_income), 0) AS avg_income,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY gender;


-- TOPIC 6: HIGHEST-RISK GROUPS


-- Q19. Which mix of overtime and pay is riskiest?
-- Insight: 58.5% of overtime workers in the lowest pay quarter left,
--          vs 7.0% to 17.5% for non-overtime groups
SELECT overtime, income_band, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY overtime, income_band
ORDER BY attrition_pct DESC;

-- Q20. How does attrition grow as risk factors add up?
-- Risk factors: overtime, lowest pay quarter, 0-1 yrs tenure, single, frequent travel
-- Insight: 6.1% with 0 factors, 24.3% with 2, 43.7% with 3
--          (4 and 5 factor groups have only 30 and 5 people, too small to rely on)
SELECT risk_factors, COUNT(*) AS employees, SUM(left_flag) AS leavers,
       ROUND(100.0 * SUM(left_flag) / COUNT(*), 1) AS attrition_pct
FROM employees GROUP BY risk_factors ORDER BY risk_factors;