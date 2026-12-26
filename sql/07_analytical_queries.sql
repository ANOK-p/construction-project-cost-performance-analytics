USE construction_analytics;

-- Q1: Which projects are over budget, and by how much (INR and %)?
WITH budget AS (
    SELECT project_id,
           SUM(budgeted_amount) AS total_budget
    FROM project_budgets
    GROUP BY project_id
),
spent AS (
    SELECT project_id,
           SUM(amount) AS total_spent
    FROM expenses
    GROUP BY project_id
)
SELECT p.project_name,
       b.total_budget,
       s.total_spent,
       s.total_spent - b.total_budget AS over_budget_amount,
       ROUND((s.total_spent - b.total_budget) / b.total_budget * 100, 1) AS over_budget_pct
FROM projects p
JOIN budget b ON b.project_id = p.project_id
JOIN spent  s ON s.project_id = p.project_id
WHERE s.total_spent > b.total_budget
ORDER BY over_budget_amount DESC;

-- Q2: Budget vs actual spending by expense category
-- Only projects that have started are included (planned projects have no spending yet).
WITH budget_cat AS (
    SELECT pb.category_id,
           SUM(pb.budgeted_amount) AS total_budget
    FROM project_budgets pb
    JOIN projects p ON p.project_id = pb.project_id
    WHERE p.status <> 'PLANNED'
    GROUP BY pb.category_id
),
spent_cat AS (
    SELECT category_id,
           SUM(amount) AS total_spent
    FROM expenses
    GROUP BY category_id
)
SELECT c.category_name,
       b.total_budget,
       IFNULL(s.total_spent, 0) AS total_spent,
       IFNULL(s.total_spent, 0) - b.total_budget AS variance,
       ROUND((IFNULL(s.total_spent, 0) - b.total_budget) / b.total_budget * 100, 1) AS variance_pct
FROM expense_categories c
JOIN budget_cat b ON b.category_id = c.category_id
LEFT JOIN spent_cat s ON s.category_id = c.category_id
ORDER BY variance DESC;

-- Q3: Monthly expenditure trend across all projects
SELECT DATE_FORMAT(expense_date, '%Y-%m') AS expense_month,
       COUNT(*)                          AS expense_count,
       SUM(amount)                       AS monthly_spend
FROM expenses
GROUP BY DATE_FORMAT(expense_date, '%Y-%m')
ORDER BY expense_month;

-- Q3b: Monthly spend with a running (cumulative) total
WITH monthly AS (
    SELECT DATE_FORMAT(expense_date, '%Y-%m') AS expense_month,
           SUM(amount) AS monthly_spend
    FROM expenses
    GROUP BY DATE_FORMAT(expense_date, '%Y-%m')
)
SELECT expense_month,
       monthly_spend,
       SUM(monthly_spend) OVER (ORDER BY expense_month) AS cumulative_spend
FROM monthly
ORDER BY expense_month;

-- Q4: Delayed projects and delay in days
-- Finish date = actual end date if completed, otherwise the expected end date.
SELECT project_name,
       status,
       planned_end_date,
       COALESCE(actual_end_date, expected_end_date) AS finish_date,
       DATEDIFF(COALESCE(actual_end_date, expected_end_date), planned_end_date) AS delay_days
FROM projects
WHERE DATEDIFF(COALESCE(actual_end_date, expected_end_date), planned_end_date) > 0
ORDER BY delay_days DESC;

-- Q5: Average completion percentage by project status
SELECT status,
       COUNT(*)                         AS project_count,
       ROUND(AVG(completion_percent), 1) AS avg_completion_percent
FROM projects
GROUP BY status
ORDER BY avg_completion_percent DESC;