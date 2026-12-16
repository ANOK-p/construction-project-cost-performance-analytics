# Problem Statement

## Company (simulated)
A mid-sized construction company based in Maharashtra, India, runs several
residential and commercial building projects at the same time. All figures
are in INR. The data in this project is synthetic and does not belong to any
real company.

## Problem
Project budgets, expenses, purchase orders and contractor details are kept in
separate spreadsheets. Management cannot quickly see which projects are over
budget, which are running late, or which suppliers and contractors account
for the largest spending. Problems are usually noticed only after costs have
already overrun.

## Proposed solution
This project builds a MySQL database that stores projects, budgets by
category, purchase orders, expenses, suppliers and contractors in one
structured place. SQL queries and views calculate budget variance, schedule
delays and supplier and contractor spending. Power BI dashboards present
these results so management can monitor cost and performance in one view.

## Scope of this version
Included: 6 tables, 8 analytical queries, 2 views, 2 Power BI pages
(Executive Overview and Financial Analysis).
Planned for later: staging and data cleaning layer, Project Performance and
Procurement dashboards, stored procedures, triggers, backup and roles, and
earned value metrics (CPI/SPI).