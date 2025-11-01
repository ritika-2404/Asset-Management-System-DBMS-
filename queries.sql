-- List all active assets
SELECT asset_id, asset_name, category, current_value
FROM Assets
WHERE status = 'Active';

-- Total depreciation expense
SELECT SUM(cost - current_value) AS total_depreciation
FROM Assets;

-- Assets allocated to employee 101
SELECT a.asset_name, al.allocation_date, al.status
FROM Assets a
JOIN Allocations al ON a.asset_id = al.asset_id
WHERE al.employee_id = 101;

-- Maintenance history for asset 3
SELECT m.maintenance_date, m.description, m.cost
FROM Maintenance m
WHERE m.asset_id = 3;

-- Complete audit trail
SELECT asset_id, action, action_date, performed_by
FROM Audit_Trail
ORDER BY action_date DESC;
