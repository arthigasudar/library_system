# Library System Database Assignment

This repository contains a full MySQL implementation for a small library system, fulfilling the **Assignment 2A** requirements.

## Files Included

- **`01_schema.sql`** - Contains the logic to cleanly create the database, build tables, declare schema constraints (data types, primary keys, foreign keys), and set up performance indexes.
- **`02_data.sql`** - Seeds the database with sample records (spanning Active, Returned, and Overdue borrowing scenarios) and demonstrates core CRUD data operations (`UPDATE`, `DELETE`).
- **`03_queries.sql`** - Exhibits specific queries to solve for analytical scenarios (listing loans, searching members, aggregating totals, and filtering date logic to find overdue loans).

## How to Test and Reproduce

### 1. Using phpMyAdmin (Preferred for XAMPP users)
1. Confirm the MySQL module is running in your XAMPP Control Panel.
2. Open strings in a browser: `http://localhost/phpmyadmin/`.
3. In the top navbar, select **Import**.
4. Upload the files sequentially:
   - First add `01_schema.sql` and run it.
   - Second, add `02_data.sql`.
   - Finally, add `03_queries.sql`. (This final script executes printouts and outputs matching the assignment instructions directly in the output console).

### 2. Using Command Line (CLI)
Navigate to this directory inside your terminal and load the MySQL interactive shell:

```bash
# Log into your local MySQL
C:\xampp\mysql\bin\mysql.exe -u root -p

# (Press Enter if you have no password set on XAMPP)

# Run the files by simply sourcing them in sequential order:
source 01_schema.sql;
source 02_data.sql;
source 03_queries.sql;
```

## Skills Demonstrated
- Creating and dropping databases and tables safely.
- Data types handled: `VARCHAR`, `INT`, `DECIMAL`, `DATE`, `BOOLEAN`.
- Core CRUD manipulating (`INSERT`, `SELECT`, `UPDATE`, `DELETE`).
- Detailed SQL filtering using `WHERE`, `ORDER BY`, and `LIMIT`.
- Foreign keys and one-to-many integrations (`books` -> `borrow_records` <- `members`).
- `INNER JOIN` and `LEFT JOIN` operations across relations.
- Using aggregation functions (`COUNT`, `SUM`, `AVG`, `GROUP BY`).
- Working with date formulas (`DATEDIFF()`, `CURRENT_DATE()`).
- Utilizing custom Indexes.
