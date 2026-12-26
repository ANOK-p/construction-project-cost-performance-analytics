# Construction Project Cost & Performance Analytics

A MySQL and Power BI project that simulates a construction company in Maharashtra, India. It tracks project budgets, expenses, purchase orders, suppliers and contractors, so management can see which projects are over budget or delayed.

**All data in this project is synthetic. It does not belong to any real company.**

## Database design

![ER diagram](screenshots/er_diagram.png)

| Table | One row represents |
|---|---|
| contractors | One contractor company |
| suppliers | One material supplier |
| expense_categories | One cost category (Labour, Material, Equipment, Subcontractor, Overheads) |
| projects | One construction project, with planned, expected and actual dates |
| project_budgets | The budget for one project in one category |
| purchase_orders | One order placed with a supplier for a project |
| expenses | One amount spent, optionally linked to a purchase order |

## How to run

Run the scripts in `sql/` in this order, using MySQL 8.0:

1. `01_schema.sql` creates the database and tables (it drops and recreates the database)
2. `02_lookup_data.sql` loads expense categories
3. `03_projects_data.sql` loads 12 projects
4. `03b_fix_expected_dates.sql` adjusts forecast end dates for active projects
5. `03c_fix_contractors.sql` renames two contractors to general builders
6. `04_budgets_data.sql` generates 60 budget rows
7. `05_purchase_orders_data.sql` loads 41 purchase orders
8. `06_expenses_data.sql` generates 861 expenses
9. `08_views.sql` creates two reporting views for Power BI

Contractors and suppliers are loaded from `data/contractors.csv` and `data/suppliers.csv` with the MySQL Workbench Table Data Import Wizard. Run that step after `01_schema.sql` and before `03_projects_data.sql`.

Expense categories are loaded by `02_lookup_data.sql`; `data/expense_categories.csv` is kept for reference.

`07_analytical_queries.sql` holds the analytical queries. Run it after the data is loaded.

## Data summary

| Table | Rows |
|---|---|
| contractors | 5 |
| suppliers | 8 |
| expense_categories | 5 |
| projects | 12 (5 completed, 5 active, 2 planned) |
| project_budgets | 60 |
| purchase_orders | 41 |
| expenses | 861 |

## Status

| Item | State |
|---|---|
| Problem statement and business questions | Done |
| Schema (7 tables) and ER diagram | Done |
| Synthetic data for all 7 tables | Done |
| Analytical SQL queries | 5 of 8 done (Q1 to Q5); Q6 to Q8 planned |
| Views | Done (2 views) |
| Power BI dashboards | Planned |

## Documents

- [Problem statement](docs/problem_statement.md)
- [Business questions](docs/business_questions.md)