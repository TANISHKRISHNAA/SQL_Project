WITH 
customer_ltv AS (
SELECT 
	customerkey ,
	cleaned_name,
	ROUND(SUM(total_net_revenue) :: NUMERIC,2) AS total_ltv
FROM 
	cohort_analysis
GROUP BY
	customerkey, cleaned_name
ORDER BY 
	customerkey, cleaned_name ),
customer_segments AS (
	SELECT
		PERCENTILE_CONT(0.25) WITHIN GROUP(ORDER BY total_ltv) AS ltv_25th_percentile,
		PERCENTILE_CONT(0.75) WITHIN GROUP(ORDER BY total_ltv) AS ltv_75th_percentile
	FROM
		customer_ltv ),
segment_values AS (
SELECT
	customerkey ,
	cleaned_name,
	total_ltv,
		CASE 	
		WHEN total_ltv <= ltv_25th_percentile THEN '1-Low-Value'
		WHEN total_ltv > ltv_25th_percentile AND total_ltv <= ltv_75th_percentile THEN '2-Mid-Value'
		ELSE '3-High-Value'
	END AS customer_segment
	
FROM 
	customer_ltv ,
	customer_segments)

SELECT
	customer_segment,
	SUM(total_ltv ) AS total_ltv,
	COUNT(customerkey) AS customer_count,
	ROUND(SUM(total_ltv ):: NUMERIC/COUNT(customerkey),2) AS average_ltv
FROM segment_values
GROUP BY
	customer_segment
ORDER BY
	customer_segment  DESC