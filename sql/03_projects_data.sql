USE construction_analytics;

INSERT INTO projects
(project_name, project_type, city, contractor_id, start_date, planned_end_date,
 expected_end_date, actual_end_date, status, completion_percent)
VALUES
('Orange Heights Phase 1',  'Residential', 'Nagpur', 2, '2024-01-15', '2025-03-31', '2025-05-15', '2025-05-10', 'COMPLETED', 100),
('Lakeview Apartments',     'Residential', 'Pune',   1, '2023-06-01', '2024-09-30', '2024-09-30', '2024-09-20', 'COMPLETED', 100),
('Central Business Tower',  'Commercial',  'Mumbai', 3, '2023-03-01', '2024-08-31', '2024-10-31', '2024-10-28', 'COMPLETED', 100),
('Godavari Mall Complex',   'Commercial',  'Nashik', 4, '2023-09-15', '2024-12-31', '2024-12-31', '2024-12-22', 'COMPLETED', 100),
('Green Valley Villas',     'Residential', 'Nagpur', 5, '2023-11-01', '2025-01-31', '2025-01-31', '2025-01-25', 'COMPLETED', 100),
('Skyline Residency',       'Residential', 'Pune',   1, '2024-07-01', '2026-03-31', '2026-06-30', NULL, 'ACTIVE', 72),
('Nagpur IT Park',          'Commercial',  'Nagpur', 2, '2024-09-01', '2026-02-28', '2026-05-31', NULL, 'ACTIVE', 65),
('Harbour View Offices',    'Commercial',  'Mumbai', 3, '2025-01-10', '2026-07-31', '2026-10-15', NULL, 'ACTIVE', 45),
('Temple Road Apartments',  'Residential', 'Nashik', 4, '2025-02-01', '2026-08-31', '2026-08-31', NULL, 'ACTIVE', 55),
('Riverside Homes',         'Residential', 'Nagpur', 5, '2025-06-01', '2027-01-31', '2027-01-31', NULL, 'ACTIVE', 25),
('Pune Tech Hub',           'Commercial',  'Pune',   1, '2027-02-01', '2028-03-31', '2028-03-31', NULL, 'PLANNED', 0),
('Mumbai Seaside Towers',   'Residential', 'Mumbai', 3, '2027-04-01', '2028-09-30', '2028-09-30', NULL, 'PLANNED', 0);