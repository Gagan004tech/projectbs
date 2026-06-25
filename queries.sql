-- 1. Top 5 funds by AUM
SELECT fund_id, SUM(aum) AS total_aum
FROM fact_aum
GROUP BY fund_id
ORDER BY total_aum DESC
LIMIT 5;

-- 2. Average NAV per month
SELECT strftime('%Y-%m', date) AS month, AVG(nav) AS avg_nav
FROM fact_nav
GROUP BY month
ORDER BY month;

-- 3. SIP YoY growth
SELECT strftime('%Y', date) AS year, COUNT(*) AS sip_count
FROM fact_transactions
WHERE transaction_type = 'SIP'
GROUP BY year
ORDER BY year;

-- 4. Transactions by state
SELECT state, COUNT(*) AS txn_count
FROM fact_transactions
GROUP BY state
ORDER BY txn_count DESC;

-- 5. Funds with expense_ratio < 1%
SELECT fund_id, expense_ratio
FROM fact_performance
WHERE expense_ratio < 1.0;

-- 6. Highest return fund
SELECT fund_id, MAX(return) AS max_return
FROM fact_performance;

-- 7. Average expense ratio by category
SELECT f.category, AVG(p.expense_ratio) AS avg_expense_ratio
FROM fact_performance p
JOIN dim_fund f ON p.fund_id = f.fund_id
GROUP BY f.category;

-- 8. Monthly redemption amounts
SELECT strftime('%Y-%m', date) AS month, SUM(amount) AS total_redemption
FROM fact_transactions
WHERE transaction_type = 'Redemption'
GROUP BY month
ORDER BY month;

-- 9. Yearly lumpsum investment totals
SELECT strftime('%Y', date) AS year, SUM(amount) AS total_lumpsum
FROM fact_transactions
WHERE transaction_type = 'Lumpsum'
GROUP BY year
ORDER BY year;

-- 10. NAV trend for a specific fund (e.g., Axis_Bluechip)
SELECT date, nav
FROM fact_nav
WHERE fund_id = (SELECT fund_id FROM dim_fund WHERE fund_name = 'Axis_Bluechip')
ORDER BY date;
