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