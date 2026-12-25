-- Question: How does monthly revenue change over time?
-- Note: only delivered orders; revenue = sum of item price (R$)

SELECT strftime('%Y-%m', o.order_purchase_timestamp) AS month,
       SUM(oi.price) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY month
ORDER BY month;














