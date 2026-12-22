-- Fill the table with 1,000,000 fake orders
\timing on
SELECT setseed(0.42);

INSERT INTO orders (customer_id, status, total, created_at)
SELECT
    1 + floor(random() * 100000)::int,
    CASE
        WHEN r < 0.70 THEN 'delivered'
        WHEN r < 0.85 THEN 'shipped'
        WHEN r < 0.95 THEN 'pending'
        ELSE 'cancelled'
    END,
    round((5 + random() * 495)::numeric, 2),
    timestamptz '2026-12-01' - random() * interval '730 days'
FROM (SELECT random() AS r FROM generate_series(1, 1000000)) AS s;

ANALYZE orders;
