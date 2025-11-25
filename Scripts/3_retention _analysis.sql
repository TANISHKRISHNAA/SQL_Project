WITH customer_last_purchase AS (
SELECT 
	customerkey,
	cleaned_name,
	first_purchase_date,
	cohort_year,
	MAX(orderdate):: DATE AS last_purchase_date
FROM 
	cohort_analysis
WHERE
	first_purchase_date < (SELECT MAX(orderdate) FROM sales) - INTERVAL '6 months'
GROUP BY
	customerkey, cleaned_name,first_purchase_date, cohort_year
),
churned_customers AS (
SELECT
	customerkey,
	cleaned_name,
	cohort_year,
	last_purchase_date,
	CASE
		WHEN last_purchase_date < (SELECT MAX(orderdate) FROM sales) - INTERVAL '6 months' THEN 'Churned'
		ELSE 'Active'
	END AS customer_status
FROM 
	customer_last_purchase
ORDER BY 
	customerkey)
	
SELECT 
	cohort_year,
	customer_status,
	COUNT(customerkey) AS num_customers,
	SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year) AS total_customers,
	ROUND(100 * COUNT(customerkey)/SUM(COUNT(customerkey)) OVER(PARTITION BY cohort_year), 2) AS status_percentage
FROM 
	churned_customers
GROUP BY
	cohort_year, customer_status 