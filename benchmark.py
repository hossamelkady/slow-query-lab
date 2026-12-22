import random
import statistics
import time

import psycopg

QUERY = """
    SELECT id, status, total, created_at
    FROM orders
    WHERE customer_id = %s
    ORDER BY created_at DESC
    LIMIT 10
"""


def main(runs=50):
    rng = random.Random(7)
    with psycopg.connect("dbname=shop") as conn:
        conn.execute(QUERY, (1,)).fetchall()  # warm-up

        times = []
        for _ in range(runs):
            customer = rng.randint(1, 100_000)
            start = time.perf_counter()
            conn.execute(QUERY, (customer,)).fetchall()
            times.append((time.perf_counter() - start) * 1000)

    print(f"{runs} runs, one random customer each")
    print(f"median: {statistics.median(times):8.2f} ms")
    print(f"best:   {min(times):8.2f} ms")
    print(f"worst:  {max(times):8.2f} ms")


if __name__ == "__main__":
    main()
