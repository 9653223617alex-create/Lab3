SELECT 
    w.warehouse_id AS warehouse_num,
    w.address,
    w.capacity,
    w.manager,
    p.placement_id,
    p.product_code,
    p.packages_count,
    p.shipment_date,
    p.weight,
    p.is_received
FROM warehouses w
LEFT JOIN placement p ON w.warehouse_id = p.warehouse_id
ORDER BY w.warehouse_id;