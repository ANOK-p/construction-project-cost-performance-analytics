USE construction_analytics;

INSERT INTO project_budgets (project_id, category_id, budgeted_amount)
SELECT
    p.project_id,
    c.category_id,
    ROUND(
        CASE p.project_id
            WHEN 1  THEN 100000000
            WHEN 2  THEN 120000000
            WHEN 3  THEN 250000000
            WHEN 4  THEN 180000000
            WHEN 5  THEN 90000000
            WHEN 6  THEN 200000000
            WHEN 7  THEN 220000000
            WHEN 8  THEN 280000000
            WHEN 9  THEN 110000000
            WHEN 10 THEN 150000000
            WHEN 11 THEN 240000000
            WHEN 12 THEN 300000000
        END
        *
        CASE c.category_id
            WHEN 1 THEN 0.25   -- Labour
            WHEN 2 THEN 0.40   -- Material
            WHEN 3 THEN 0.12   -- Equipment
            WHEN 4 THEN 0.15   -- Subcontractor
            WHEN 5 THEN 0.08   -- Overheads
        END
    , 2)
FROM projects p
CROSS JOIN expense_categories c;