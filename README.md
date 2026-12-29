# Construction Project Cost & Performance Analytics

A MySQL and Power BI project that simulates a construction company in Maharashtra, India. It tracks project budgets, expenses, purchase orders, suppliers and contractors, so management can see which projects are over budget or delayed.

**All data in this project is synthetic. It does not belong to any real company.**

## Dashboards

![Executive Overview](screenshots/dashboard_executive_overview.png)

![Financial Analysis](screenshots/dashboard_financial_analysis.png)

The Power BI file is `powerbi/construction_analytics.pbix`. It reads two SQL views (`v_project_financials` and `v_expense_detail`) from a local MySQL server (`localhost`, database `construction_analytics`). Enter your own MySQL credentials when you open it.

## Key findings

- 3 of the 10 projects that have started are over budget: Central Business Tower (16.0% over, 40 million INR), Nagpur IT Park (6.2%) and Harbour View Offices (1.4%).
- Total spending is about 151.9 crore INR against a total budget of 224 crore INR (the budget includes two planned projects that have not started).
- 6 projects are delayed against their planned end date. Skyline Residency and Nagpur IT Park are about 365 days behind.
- Labour (about 30%) and Material (about 28%) make up most of the spending.
- Two suppliers, Maharashtra Steel Mart (35.8%) and Shree Cement Traders (28.6%), receive about 64% of the purchase order value, and each has 4 late deliveries out of 9 late deliveries in total.
- Deccan Infra Contractors has the largest portfolio (830 million INR) and the worst cost result: its completed project finished 16.0% over budget, and 2 of its 3 projects are delayed.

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

`07_analytical_queries.sql` holds the eight analytical queries (Q1 to Q8). Run it after the data and the views exist, because Q8 reads from `v_project_financials`.

## Analytical queries

| Query | Business question | SQL techniques |
|---|---|---|
| Q1 | Which projects are over budget, and by how much? | CTEs, JOIN, WHERE |
| Q2 | Budget vs actual spending by expense category | CTEs, LEFT JOIN, IFNULL |
| Q3 | Monthly expenditure trend, with a running total | GROUP BY, window function |
| Q4 | Which projects are delayed, and by how many days? | COALESCE, DATEDIFF |
| Q5 | Average completion percentage by project status | AVG, GROUP BY |
| Q6 | Which suppliers receive the most purchase order value, and what share? | JOIN, GROUP BY, window function |
| Q7 | Which suppliers have the most late or pending orders? | CASE, GROUP BY, HAVING |
| Q8 | How do contractors perform on cost and schedule? | CASE, aggregates over a view |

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
| Analytical SQL queries | Done (Q1 to Q8) |
| Views | Done (2 views) |
| Power BI dashboards | 2 pages done (Executive Overview, Financial Analysis); Project Performance and Procurement pages planned |
| Staging and cleaning layer, stored procedures, triggers, backup and roles | Planned |
| Earned value metrics (CPI/SPI) | Planned |

## Documents

- [Problem statement](docs/problem_statement.md)
- [Business questions](docs/business_questions.md)