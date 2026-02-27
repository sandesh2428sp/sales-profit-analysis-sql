Sales & Profit Analysis Using SQL

Project Overview
This project performs end-to-end sales and profitability analysis using SQL on retail transactional data. The objective is to derive actionable business insights such as revenue trends, product performance, and city-level sales distribution.

---
 Business Questions Solved

- What is the total revenue per month?
- Which product line generates the highest profit?
- Which city performs best in terms of revenue?
- What is the average order value?
- What are the top 10 highest-value transactions?
- How do products rank based on total profit?
- What is the running monthly revenue trend?

---

SQL Concepts Used

- GROUP BY
- Aggregations (SUM, AVG, COUNT)
- ORDER BY
- Subqueries
- CASE WHEN (if extended)
- Window Functions (RANK, Running Total)
- DATE formatting

---

 Database Schema

Table: `sales_data`

Columns:
- invoice_id
- branch
- city
- customer_type
- gender
- product_line
- unit_price
- quantity
- tax_5_percent
- total
- dates
- times
- payment
- cogs
- gross_margin_per
- gross_income
- rating

Key Insights Derived

- Identified top-performing product lines by profit
- Analyzed monthly revenue growth trends
- Compared city-level revenue performance
- Calculated average order value
- Ranked products using window functions

---

 Sample Query Example

```sql
SELECT 
    product_line,
    SUM(gross_income) AS total_profit,
    RANK() OVER (ORDER BY SUM(gross_income) DESC) AS profit_rank
FROM sales_data
GROUP BY product_line;