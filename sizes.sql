-- What do the table and its indexes cost in disk space?
SELECT relname AS name, pg_size_pretty(pg_relation_size(oid)) AS size
FROM pg_class
WHERE relname LIKE '%orders%' AND relkind IN ('r', 'i')
ORDER BY pg_relation_size(oid) DESC;
