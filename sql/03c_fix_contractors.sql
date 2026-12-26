USE construction_analytics;

UPDATE contractors
SET contractor_name = 'Konkan Builders and Developers',
    specialization  = 'Commercial Construction'
WHERE contractor_id = 4;

UPDATE contractors
SET contractor_name = 'Godavari Residential Builders',
    specialization  = 'Residential Construction'
WHERE contractor_id = 5;