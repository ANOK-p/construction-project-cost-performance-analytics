USE construction_analytics;

-- Part 1: one Material expense for every delivered purchase order
INSERT INTO expenses (project_id, category_id, po_id, expense_date, amount, description)
SELECT project_id, 2, po_id, actual_delivery_date, po_amount,
       CONCAT('Material delivery - PO ', po_id)
FROM purchase_orders
WHERE status = 'DELIVERED';

-- Part 2: monthly Labour, Equipment, Subcontractor and Overheads (no PO)
INSERT INTO expenses (project_id, category_id, po_id, expense_date, amount, description)
WITH RECURSIVE n AS (
    SELECT 0 AS k
    UNION ALL
    SELECT k + 1 FROM n WHERE k < 35
)
SELECT
    p.project_id,
    pb.category_id,
    NULL,
    DATE_ADD(p.start_date, INTERVAL n.k MONTH),
    ROUND(
        pb.budgeted_amount
        * (p.completion_percent / 100)
        * CASE p.project_id
              WHEN 1 THEN 1.10
              WHEN 2 THEN 1.10
              WHEN 3 THEN 1.40   -- over budget
              WHEN 4 THEN 1.25
              WHEN 5 THEN 1.20
              WHEN 6 THEN 1.00
              WHEN 7 THEN 2.00   -- over budget
              WHEN 8 THEN 3.00   -- over budget
              WHEN 9 THEN 1.00
              WHEN 10 THEN 1.00
          END
        / (TIMESTAMPDIFF(MONTH, p.start_date,
              LEAST(IFNULL(p.actual_end_date, CAST('2026-12-17' AS DATE)),
                    CAST('2026-12-17' AS DATE))) + 1)
    , 2),
    CONCAT(c.category_name, ' - month ', n.k + 1)
FROM projects p
JOIN project_budgets pb
     ON pb.project_id = p.project_id AND pb.category_id IN (1, 3, 4, 5)
JOIN expense_categories c ON c.category_id = pb.category_id
JOIN n
     ON DATE_ADD(p.start_date, INTERVAL n.k MONTH)
        <= LEAST(IFNULL(p.actual_end_date, CAST('2026-12-17' AS DATE)),
                 CAST('2026-12-17' AS DATE))
WHERE p.status <> 'PLANNED';