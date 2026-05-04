
-- 1) Total Daily Sales
SELECT
    year,
    ROUND (sum (total_daily_sales) :: numeric, 2) AS total_sales
from
    pharma_sales
Group By
    year
ORDER BY
    total_sales DESC;

-- 2) Best Selling Drug Category
SELECT
    ROUND (SUM(pain_relief_paracetamol) :: numeric, 2) AS paracetamol,
    ROUND (SUM (anxiety_drugs) :: numeric, 2) AS anxiety,
    ROUND (SUM (respiratory_drugs) :: numeric, 2) AS resporatory,
    ROUND (SUM (anti_inflammatory_diclofenac) :: numeric, 2 )AS diclofenac,
    ROUND (SUM (anti_inflammatory_ibuprofen):: numeric, 2 )AS ibuprofen,
    ROUND (SUM (pain_relief_aspirin):: numeric, 2) AS aspirin,
    ROUND (SUM (allergy_drugs) :: numeric, 2 ) AS allergy,
    ROUND (SUM (sleeping_drugs):: numeric, 2) AS sleep
 FROM
    pharma_sales;

-- 3)  Monthly sales trend
SELECT  
    month_number,
    Round (SUM (total_daily_sales) :: numeric, 2)AS monthly_sales
FROM
    pharma_sales
GROUP BY
    month_number
ORDER BY
    month_number;

-- 4)  Best day of the week
SELECT
    day_of_the_week,
    Round (AVG (total_daily_sales) :: numeric, 2) AS avg_daily_sales
FROM
    pharma_sales
GROUP BY
    day_of_the_week
ORDER BY
    avg_daily_sales;


