-- Fix 1: an index on the column we filter by
\timing on
CREATE INDEX idx_orders_customer ON orders (customer_id);
