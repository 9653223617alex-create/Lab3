SELECT 
    w.warehouse_id AS registered_warehouse_id,
    w.address,
    w.capacity,
    w.manager,
    p.placement_id,
    p.warehouse_id AS placement_warehouse_id,
    p.product_code,
    p.packages_count,
    p.shipment_date,
    p.weight,
    p.is_received
FROM warehouses w
RIGHT JOIN placement p ON w.warehouse_id = p.warehouse_id
ORDER BY p.placement_id;