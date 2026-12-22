-- Fix 2: one index for the filter AND the sort
\timing on
DROP INDEX idx_orders_customer;
CREATE INDEX idx_orders_customer_created ON orders (customer_id, created_at DESC);
