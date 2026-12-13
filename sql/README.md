# SQL

`data/cafe.db` is a SQLite database: 3 months of orders from a café with 3 branches in Addis Ababa.

| Table | One row is |
|---|---|
| `sales` | one item on one order (date, time, branch, waiter, item, qty, unit price, payment) |
| `menu` | one item (category, price in birr) |
| `branches` | one branch (area, opening date) |

Open it with any free SQLite tool, or in a notebook (`notebooks/`). Start with `week03-first-queries.sql`.
