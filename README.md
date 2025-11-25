# SQL - Sales Analysis

## Overview
An in-depth analysis of customer behavior, retention trends, and lifetime value for an e-commerce business, aimed at strengthening retention strategies and maximizing revenue growth.

## Business Questions
1. **Customer Segmentation** — Which customers drive the most value and what are their defining attributes?

2. **Cohort Analysis** — How does revenue contribution vary across customer cohorts over time?

3. **Retention Analysis** — Which customers have lapsed (not purchased recently) and are at risk of churn?

## Analysis Approach

### 1. Customer Segmentation Anlaysis

- Grouped customers based on their Total Lifetime Value (LTV).

- Classified them into High-, Mid-, and Low-Value segments.

- Computed essential metrics, including total revenue contribution per segment.

🖥️ Query: [1_customer_segmentation.sql](/Scripts/1_customer_segmentation.sql)

📊 **Visualizations**

![Customer Segmentation](/images/customer_segmentation.png)

🔍 **Key Findings**

- The High-Value segment (top 25% of customers) contributes 66% of total revenue ($135.4M).

- The Mid-Value group (50% of customers) accounts for 32% of revenue ($66.6M).

- The Low-Value segment (bottom 25%) generates only 2% of revenue ($4.3M).

💼 **Business Insights**

- High-Value (66% revenue): Introduce a premium/VIP program for the 12,372 top customers, as each customer has a strong impact on overall revenue.

- Mid-Value (32% revenue): Implement targeted promotions and upgrade pathways to elevate this group’s contribution—potential to grow from $66.6M to $135.4M.

- Low-Value (2% revenue): Launch re-engagement and value-focused campaigns to improve purchase frequency and boost segment revenue.


### 2. Cohort Analysis

- Analyzed customer behavior and revenue patterns across yearly cohorts.

- Cohorts are defined by the year in which each customer made their first purchase.

- Evaluated retention and revenue contribution for each cohort to understand long-term customer value dynamics.

🖥️ Query: [2_cohort_analysis.sql](/Scripts/2_cohort_analysis.sql)

📊 **Visualizations**

![Cohort Analysis](/images/cohort_analysis.png)

🔍 **Key Findings**

- Revenue per customer is steadily declining, showing a weakening in individual customer value.

- Cohorts from 2022 onward are underperforming compared to earlier groups.

- Overall net revenue is increasing, but this growth is primarily driven by a higher number of customers rather than increased value from each customer.

💼 **Business Insights**

- The decline in customer value suggests the need for deeper investigation into potential issues such as pricing strategy, product experience, or customer engagement.

- A significant drop in new customer acquisitions during 2023 may pose a risk to future revenue growth.

- With both lower LTV and reduced acquisition momentum, the business may face stagnation or decline unless corrective actions are implemented.

### 3. Retention Analysis

- Identified customers who are at high risk of churn.

- Examined purchasing behavior to understand last-purchase patterns.

- Computed customer-level metrics to measure retention health.

🖥️ Query: [3_retention_analysis.sql](/Scripts/3_retention%20_analysis.sql)

📊 **Visualizations**

![Retention Analysis](/images/retention_analysis.png)

🔍 **Key Findings**

- Cohort churn levels off at around 90% after 2–3 years, showing a consistent long-term retention trend.

- Retention remains low across all cohorts (8–10%), indicating that the issue is widespread and not isolated to specific time periods.

- Recent cohorts (2022–2023) follow the same churn pattern, suggesting that without corrective action, future cohorts will continue this trend.

💼 **Business Insights**

- Improve early-stage engagement during the first 1–2 years using onboarding benefits, loyalty programs, and personalized communication to boost long-term retention.

- Prioritize win-back efforts for High-Value churned customers, as reactivating this segment delivers significantly higher ROI than broad retention campaigns.

- Use predictive churn indicators to identify at-risk users early and intervene proactively before they disengage completely.

## Power BI Report (Visual Outputs)

A Power BI report was created to visually represent the results of each SQL analysis.  
The report contains **three pages**, each focused on one of the main business questions:

1. **Customer Segmentation Visualization**
2. **Cohort Analysis Visualization**
3. **Retention Analysis Visualization**


📁 **Power BI File:**  
[SQL_Visualizations.pbix](/Power_BI/SQL_Visualisations.pbix)

### Data Connection & Query Import

- Power BI was directly connected to the PostgreSQL database, and for each analysis:

- The corresponding SQL query was executed inside Power BI.

- The resulting dataset was imported into Power BI.

- Visualizations were created based on this query-driven data model.

This ensured that the visuals accurately represent the same logic used in the SQL scripts.

### 📸 Supporting Visuals (Power BI)

Below are the helper images showing how the data was imported into Power BI:

![customer_segment_query](/images/customer_segment_query.png)

![customer_segment_load_data](/images/customer_segment_load_data.png)

### 📊 Purpose

These Power BI pages help present the SQL insights in a clear, intuitive, and business-friendly visual format, complementing the analytical findings.


## Strategic Recommendations

✅ **1. Customer Segmentation** — Strategic Actions to Maximize Value

- Prioritize High-Value customers with VIP programs, personalized offers, and retention-first strategies, as they contribute the majority of revenue.

- Create upgrade pathways for Mid-Value customers through targeted promotions, cross-sell/upsell opportunities, and loyalty incentives.

- Run cost-efficient re-engagement campaigns for Low-Value customers to increase purchase frequency without heavy acquisition spend.

✅ **2. Cohort Performance** — Actions to Reverse Declining Customer Value

- Strengthen early-stage customer engagement for new cohorts with onboarding benefits, post-purchase engagement, and personalized communication.

- Investigate the declining revenue per customer—review pricing, product experience, and customer journey friction points.

- Improve acquisition quality by optimizing marketing channels, as recent cohorts show weaker value contribution.

✅ **3. Retention & Churn** — Actions to Keep Customers Coming Back

- Build structured retention journeys for the first 1–2 years, where churn risk is highest.

- Use predictive churn models to identify at-risk customers and intervene with personalized offers before they lapse.

- Focus win-back efforts on High-Value churned customers, where reactivation delivers the highest ROI.

## Technical Details

- **Database** : PostgreSQL
- **Analysis Tools** : PostgreSQL, DBeaver CE
- **Visualizations** : Power BI

