# Why Is My SQL Query Slow? Fix It with Indexes

Source code for the Solve & Ship video **"Why Is My SQL Query Slow? Fix It with Indexes"**.

Watch the video on the Solve & Ship YouTube channel: https://www.youtube.com/@solveandship

We fill a PostgreSQL table with 1,000,000 orders, measure a slow query, read its plan with `EXPLAIN ANALYZE`, add an index, and measure again so the difference shows in real numbers.

## Requirements
- PostgreSQL 13 or newer (the video uses PostgreSQL 16)
- Python 3.10 or newer

## Run it
```bash
createdb shop
psql -d shop -f schema.sql
psql -d shop -f seed.sql

python3 -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate
pip install -r requirements.txt

python benchmark.py                # 1. measure the slow query
psql -d shop -f slow_query.sql     # 2. read the plan
psql -d shop -f add_index.sql      # 3. add an index
psql -d shop -f slow_query.sql
python benchmark.py
psql -d shop -f better_index.sql   # 4. one index for the filter and the sort
psql -d shop -f slow_query.sql
python benchmark.py
psql -d shop -f status_query.sql   # 5. when an index doesn't help
psql -d shop -f sizes.sql          # 6. what indexes cost on disk
```

If your database needs a user name, password or host, set the standard PostgreSQL variables first, for example `PGUSER=postgres PGPASSWORD=secret PGHOST=localhost`. Both `psql` and `benchmark.py` read them.

To start over: `dropdb shop`, then run the steps again.

## Results from the video
Measured on the machine used for the video. Your numbers will be different, but the gap should look similar.

| Step | `benchmark.py` median (50 runs) | `EXPLAIN ANALYZE` execution time |
|---|---|---|
| No index (parallel seq scan) | 22.88 ms | 23.122 ms |
| Index on `customer_id` | 0.14 ms | 0.202 ms |
| Index on `(customer_id, created_at DESC)` | 0.14 ms | 0.120 ms |

## Files
- `schema.sql` – the `orders` table
- `seed.sql` – inserts 1,000,000 random orders (same data every time thanks to `setseed`) and runs `ANALYZE`
- `benchmark.py` – runs the "My orders" query 50 times for random customers and prints the median, best and worst time
- `slow_query.sql` – `EXPLAIN ANALYZE` of the same query
- `add_index.sql` – fix 1: index on `customer_id`
- `better_index.sql` – fix 2: composite index on `(customer_id, created_at DESC)`, so no sort is needed
- `status_query.sql` – an index on a column with few values, and when Postgres ignores it
- `sizes.sql` – disk size of the table and each index

## Ideas to take it further
- Seed 10 million rows and see how the seq scan grows while the indexed query stays flat
- Try a query on `created_at` alone and check whether the composite index helps
- Try a partial index, for example `CREATE INDEX ... WHERE status = 'pending'`
