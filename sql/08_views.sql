USE construction_analytics;

-- View 1: one row per project with budget, spending, variance and schedule
CREATE OR REPLACE VIEW v_project_financials AS
WITH budget AS (
    SELECT project_id, SUM(budgeted_amount) AS total_budget
    FROM project_budgets
    GROUP BY project_id
),
spent AS (
    SELECT project_id, SUM(amount) AS total_spent
    FROM expenses
    GROUP BY project_id
)
SELECT p.project_id,
       p.project_name,
       p.project_type,
       p.city,
       c.contractor_name,
       p.status,
       p.completion_percent,
       p.start_date,
       p.planned_end_date,
       p.expected_end_date,
       p.actual_end_date,
       DATEDIFF(COALESCE(p.actual_end_date, p.expected_end_date), p.planned_end_date) AS delay_days,
       b.total_budget,
       IFNULL(s.total_spent, 0) AS total_spent,
       IFNULL(s.total_spent, 0) - b.total_budget AS variance,
       ROUND((IFNULL(s.total_spent, 0) - b.total_budget) / b.total_budget * 100, 1) AS variance_pct,
       CASE
           WHEN p.status = 'PLANNED' THEN 'Not started'
           WHEN IFNULL(s.total_spent, 0) > b.total_budget THEN 'Over budget'
           ELSE 'Within budget'
       END AS budget_status
FROM projects p
JOIN contractors c ON c.contractor_id = p.contractor_id
JOIN budget b ON b.project_id = p.project_id
LEFT JOIN spent s ON s.project_id = p.project_id;

-- View 2: one row per expense with project, category and supplier details
CREATE OR REPLACE VIEW v_expense_detail AS
SELECT e.expense_id,
       e.expense_date,
       DATE_FORMAT(e.expense_date, '%Y-%m') AS expense_month,
       e.project_id,
       p.project_name,
       ec.category_name,
       e.amount,
       e.description,
       e.po_id,
       s.supplier_name
FROM expenses e
JOIN projects p ON p.project_id = e.project_id
JOIN expense_categories ec ON ec.category_id = e.category_id
LEFT JOIN purchase_orders po ON po.po_id = e.po_id
LEFT JOIN suppliers s ON s.supplier_id = po.supplier_id;