SELECT 
	cohort_year,
	COUNT(DISTINCT customerkey ) AS total_customers,
	ROUND(SUM(total_net_revenue ):: NUMERIC,2) AS total_revenue,
	ROUND(SUM(total_net_revenue ):: NUMERIC/COUNT(DISTINCT customerkey ),2) AS customer_revenue
FROM
	cohort_analysis 
WHERE orderdate  = first_purchase_date 
GROUP BY
	cohort_year 