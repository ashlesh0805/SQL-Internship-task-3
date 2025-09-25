# Task 3: Writing Basic SELECT Queries

# Objective
Extract and manipulate data from multiple tables using fundamental SQL queries.

# Tools
- DB Browser for SQL*plus
- VisualStudio Code

# Deliverables
- `task-3.sql` containing queries with `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, and other filtering techniques.

# Instructions
1. Open your SQL tool of choice.  
2. Create the tables: `Products`, `Customers`, `Orders`.  
3. Execute the `task-3.sql` script.  
4. Verify the results for each query according to the task requirements.

# Key Concepts Covered
- Selecting all or specific columns (`SELECT *`, `SELECT column_name`)  
- Filtering rows (`WHERE`, `AND`, `OR`, `LIKE`, `BETWEEN`, `IN`)  
- Sorting results (`ORDER BY ASC/DESC`)  
- Limiting results (`LIMIT` or `TOP`)  
- Column aliasing (`AS`)  
- Extracting unique values (`DISTINCT`)

# Query Examples
```sql
-SELECT * FROM Products; -- Select all products
-SELECT product_name, price FROM Products; -- Select specific columns
-SELECT * FROM Products WHERE category='Electronics' AND price<100000; -- Filter with WHERE, AND, OR
-SELECT * FROM Customers WHERE customer_name LIKE 'A%'; -- Search with LIKE
-SELECT * FROM Products WHERE price BETWEEN 20000 AND 100000; -- Use BETWEEN for ranges
-SELECT * FROM Products ORDER BY price DESC; -- Sort results
-SELECT TOP 5 * FROM Products; -- Limit results
-SELECT product_name AS Item, price AS Cost FROM Products; -- Use aliases
-SELECT DISTINCT category FROM Products; -- Get unique values

# How to Run
- 1. Open your SQL tool (DB Browser for SQLite or MySQL Workbench)
- 2. Create the required tables (Products, Customers, Orders)
- 3. Copy and execute the entire task-3.sql script
- 4. Observe the outputs for each query

# Outcome
After running this task, you will have a clear understanding of:
- Retrieving data from tables  
- Applying conditional filters  
- Sorting and limiting query results  
- Using aliases and extracting distinct values

