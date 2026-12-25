-- Question: Which categories bring the most revenue, and what share of the total?
-- Note: only delivered orders; revenue = sum of item price (R$)


WITH cat AS (
  SELECT t.product_category_name_english AS category,
         SUM(oi.price) AS revenue
  FROM orders o
  JOIN order_items oi ON o.order_id = oi.order_id
  JOIN products p ON oi.product_id = p.product_id
  JOIN category_translation t ON p.product_category_name = t.product_category_name
  WHERE o.order_status = 'delivered'
  GROUP BY t.product_category_name_english
)
SELECT category, revenue,
       ROUND(100.0 * revenue / (SELECT SUM(revenue) FROM cat), 1) AS pct_of_total
FROM cat
ORDER BY revenue DESC
LIMIT 10;