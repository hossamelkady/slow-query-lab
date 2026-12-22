-- The query behind the "My orders" page
EXPLAIN (ANALYZE, COSTS OFF)
SELECT id, status, total, created_at
FROM orders
WHERE customer_id = 4242
ORDER BY created_at DESC
LIMIT 10;
