PostgreSQL Task 7 – EXPLAIN ANALYZE

Objective

To understand PostgreSQL query execution plans using "EXPLAIN ANALYZE" and study sequential scans, index scans, joins, and execution costs.

Topics Covered

1. Sequential Scan
2. Index Scan
3. Nested Loop and Hash Join
4. Index Scan with JOIN
5. Aggregate JOIN
6. Query Execution Costs

Queries Performed

Query| Description
Query 1| Sequential Scan
Query 2| Index Scan
Query 3| Multiple-table JOIN
Query 4| Index Scan with JOIN
Query 5| Aggregate JOIN

Key Concepts

- Sequential Scan: Reads rows from a table to find matching records.
- Index Scan: Uses an index to locate records efficiently.
- JOIN: Combines records from multiple tables.
- Cost: Estimated resources required to execute a query.
- Actual Time: Time taken to execute a query in milliseconds.
- Rows: Number of rows estimated or returned by the execution plan.

Tools Used

- PostgreSQL
- pgAdmin 4
- SQL

Conclusion

Successfully explored PostgreSQL query execution plans using "EXPLAIN ANALYZE". Learned how sequential scans, index scans, joins, and execution costs help understand and analyse database query performance.



