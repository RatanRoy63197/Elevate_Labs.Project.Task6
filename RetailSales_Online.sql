DROP TABLE IF EXISTS retailsale;

CREATE TABLE retailsale(
invoice_no VARCHAR(100),
stock_code VARCHAR(100),
description VARCHAR(100),
quantity INTEGER,
invoice_date DATE,
unitprice NUMERIC(10,2),
customer_id VARCHAR(100),
country VARCHAR(100)
);

SELECT * FROM retailsale;

--count of rows
SELECT COUNT (*) FROM retailsale; 

-- null value check
SELECT * FROM retailsale
WHERE invoice_no IS NULL
OR stock_code IS NULL
OR description IS NULL
OR quantity IS NULL
OR invoice_date IS NULL
OR unitprice IS NULL
OR customer_id IS NULL
OR country IS NULL;

--NULL VALUE CLENING
UPDATE retailsale
SET
invoice_no = COALESCE(invoice_no,'NA'),
stock_code = COALESCE(stock_code,'NA'),
description = COALESCE(description,'NA'),
quantity = COALESCE(quantity,0),
unitprice = COALESCE(unitprice,0),
customer_id = COALESCE(customer_id,'NA'),
country = COALESCE(country,'NA');

--null date clening
UPDATE retailsale
SET invoice_date = NULL
WHERE invoice_date IS NULL;

--SAMPLE DATA SHOWS
SELECT * FROM retailsale
LIMIT 10;

--Q1. Month-wise Revenue Analysis
SELECT 
EXTRACT(YEAR FROM invoice_date) AS year,
EXTRACT(MONTH FROM invoice_date) AS month,
SUM(quantity * unitprice) AS total_revenue
FROM retailsale
GROUP BY year, month
ORDER BY year, month;

--Q2. Year-wise Revenue Growth
SELECT 
EXTRACT(YEAR FROM invoice_date) AS year,
SUM(quantity * unitprice) AS yearly_revenue
FROM retailsale
GROUP BY year
ORDER BY year;

--Q3. Monthly Order Volume
SELECT 
EXTRACT(YEAR FROM invoice_date) AS year,
EXTRACT(MONTH FROM invoice_date) AS month,
COUNT(DISTINCT customer_id) AS total_orders
FROM retailsale
GROUP BY year, month
ORDER BY year, month;

--Q4. Top 6 Revenue Months
SELECT 
EXTRACT(YEAR FROM invoice_date) AS year,
EXTRACT(MONTH FROM invoice_date) AS month,
SUM(quantity * unitprice) AS total_revenue
FROM retailsale
GROUP BY year, month
ORDER BY total_revenue DESC
LIMIT 6;

--Q5. Specific 2010 Year Revenue
SELECT 
EXTRACT(MONTH FROM invoice_date) AS month,
SUM(quantity * unitprice) AS total_revenue
FROM retailsale
WHERE EXTRACT(YEAR FROM invoice_date) = 2010
GROUP BY month
ORDER BY month;

--Q6. Top 5 Best Performing Overall Months
SELECT 
EXTRACT(YEAR FROM invoice_date) AS year,
EXTRACT(MONTH FROM invoice_date) AS month,
SUM(quantity * unitprice) AS revenue
FROM retailsale
GROUP BY year, month
ORDER BY revenue DESC
LIMIT 5;

--Q7. Specific 2011 Year Revenue
SELECT 
EXTRACT(MONTH FROM invoice_date) AS month,
SUM(quantity * unitprice) AS total_revenue
FROM retailsale
WHERE EXTRACT(YEAR FROM invoice_date) = 2011
GROUP BY month
ORDER BY month;

--Q8. Month Wise Order & Revenue Analysis
SELECT 
EXTRACT(YEAR FROM invoice_date) AS year,
EXTRACT(MONTH FROM invoice_date) AS month,
SUM(quantity * unitprice) AS total_revenue,
COUNT(DISTINCT customer_id) AS total_orders
FROM retailsale
GROUP BY year, month
ORDER BY year, month;

--Q9. Weekday Wise Order Insight
SELECT 
TO_CHAR(invoice_date, 'Day') AS weekday,
SUM(quantity * unitprice) AS total_revenue,
COUNT(DISTINCT customer_id) AS total_orders
FROM retailsale
GROUP BY weekday
ORDER BY total_revenue DESC;

--Q10. Quarter Wise Performance Analysis
SELECT 
EXTRACT(YEAR FROM invoice_date) AS year,
EXTRACT(QUARTER FROM invoice_date) AS quarter,
SUM(quantity * unitprice) AS total_revenue,
COUNT(DISTINCT customer_id) AS total_orders
FROM retailsale
GROUP BY year, quarter
ORDER BY year, quarter;

--Q11. Top 5 Revenue Months
SELECT 
EXTRACT(YEAR FROM invoice_date) AS year,
EXTRACT(MONTH FROM invoice_date) AS month,
SUM(quantity * unitprice) AS total_revenue
FROM retailsale
WHERE invoice_date BETWEEN '2010-01-01' AND '2011-12-31'
GROUP BY year, month
ORDER BY total_revenue DESC
LIMIT 5;

--Q12. Months Wise Overall Growth
SELECT 
EXTRACT(MONTH FROM invoice_date) AS MONTH,
SUM(quantity * unitprice) AS total_revenue,
COUNT(DISTINCT customer_id) AS total_orders
FROM retailsale
GROUP BY MONTH
ORDER BY MONTH;

--Q13. Quarter Ranking by Revenue
SELECT 
EXTRACT(YEAR FROM invoice_date) AS year,
EXTRACT(QUARTER FROM invoice_date) AS quarter,
SUM(quantity * unitprice) AS total_revenue
FROM retailsale
GROUP BY year, quarter
ORDER BY total_revenue DESC;



