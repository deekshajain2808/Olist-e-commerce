# Project notes

## Day 1
- orders table: 99,441 rows
- customer_id changes with every order; customer_unique_id is the real person. Use customer_unique_id for repeat customers.
- Excel Remove Duplicates: 3,345 duplicate rows, 96,096 unique.

## Day 2
- Setup: SQLite (olist.db in data/ folder), imported all CSVs.
- 7 order statuses. 96,478 delivered.
- 8 delivered orders have no delivery date (found by query, not assumed).
- order_id is unique.

## Revenue by month
- Data: Sept 2016 to Oct 2018. Dec 2016 has only 1 order. Oct 2018 has only 1 order.
- Revenue (delivered only) goes up to Aug 2018.
- My own observation: [yahan khud likho ki trend kaisa dikha]

## Top categories
- Top 3 = 26.2%, top 10 = 63.2%.
- health_beauty 9.5%, watches_gifts 8.9%, bed_bath_table 7.8%.

## Mistakes and learnings
- Wrote 'DELIVERD' and GROUP BY STATUS earlier; text values are case-sensitive.
- Assumed delivered orders always have a delivery date. The query showed otherwise.

## Next
- Question 3: repeat customers (customer_unique_id)