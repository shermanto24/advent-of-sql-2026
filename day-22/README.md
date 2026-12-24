# Day 22: Two trips 🛷

## Problem Summary
- **Tables used:** `nice_list_log`, `children`, `wishes`, `toys`, `flights`, `reindeer`
- **Description:** Using the true list and delivery order (biggest offset first), compute the running total of the load. A time zone goes on trip 1 if the running total up to and including it is at most the capacity of the reindeer that have flown since `2026-11-26`, otherwise trip 2. Return `utc_offset`, `cumulative_kg` and `trip`, in delivery order.
## Solution
See [`solution.sql`](./solution.sql).
