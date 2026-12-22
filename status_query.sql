-- Does an index on status help? It depends on how many rows match.
CREATE INDEX IF NOT EXISTS idx_orders_status ON orders (status);

EXPLAIN (ANALYZE, COSTS OFF)
SELECT sum(total) FROM orders WHERE status = 'cancelled';

EXPLAIN (ANALYZE, COSTS OFF)
SELECT sum(total) FROM orders WHERE status = 'delivered';
