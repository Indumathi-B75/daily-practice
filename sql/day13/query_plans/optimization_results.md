# Day 13 – SQL Query Optimization Results

## Objective
Compare query performance before and after creating a composite B-tree index.

## Index Created

```sql
CREATE INDEX idx_retail_customer_date
ON day13_online_retail_cleaned (customer_id, invoice_date);
```

## Query Objective
Calculate daily spending for customer 17850 during December 2010.

## Before Optimization
- Execution Time: 55.271 ms
- Scan Method: Parallel Sequential Scan
- Rows returned to aggregation: 297
- Shared Buffers: 2392 hits, 6368 reads

## After Optimization
- Execution Time: 2.564 ms
- Scan Method: Bitmap Index Scan and Bitmap Heap Scan
- Rows returned to aggregation: 297
- Shared Buffers: 3 hits, 19 reads

## Performance Improvement

Execution time reduced by approximately 95.36%.

The composite index improved filtering on customer_id and invoice_date.

## Conclusion
The execution plan changed from a Parallel Sequential Scan to a Bitmap Index Scan followed by a Bitmap Heap Scan. The measured execution time decreased from 55.271 ms to 2.564 ms.

This demonstrates how an appropriately designed composite index can improve query performance for selective filtering conditions.
