-- 1. Нарушение ссылочной целостности
ALTER TABLE placement DROP CONSTRAINT fk_warehouse;

INSERT INTO placement (warehouse_id, product_code, packages_count, shipment_date, weight, is_received) VALUES
(99, 3001, 40, '2026-11-01', 750.00, TRUE),
(100, 3002, 25, '2026-11-05', 420.50, FALSE);

-- 2. Запрос с левосторонним соединением (LEFT JOIN)
SELECT 
    w.warehouse_id AS warehouse_num,
    w.address,
    w.capacity,
    w.manager,
    p.product_code,
    p.packages_count,
    p.shipment_date,
    p.weight,
    p.is_received
FROM warehouses w
LEFT JOIN placement p ON w.warehouse_id = p.warehouse_id
ORDER BY w.warehouse_id;

-- 3. Запрос с правосторонним соединением (RIGHT JOIN)
SELECT 
    w.warehouse_id AS registered_warehouse_id,
    w.address,
    w.capacity,
    w.manager,
    p.warehouse_id AS placement_warehouse_id,
    p.product_code,
    p.packages_count,
    p.shipment_date,
    p.weight,
    p.is_received
FROM warehouses w
RIGHT JOIN placement p ON w.warehouse_id = p.warehouse_id
ORDER BY p.warehouse_id, p.product_code;

-- 4. Поиск нарушений и восстановление ссылочной целостности
SELECT p.*
FROM warehouses w
RIGHT JOIN placement p ON w.warehouse_id = p.warehouse_id
WHERE w.warehouse_id IS NULL;

DELETE FROM placement
WHERE warehouse_id NOT IN (SELECT warehouse_id FROM warehouses);

ALTER TABLE placement
ADD CONSTRAINT fk_warehouse
    FOREIGN KEY (warehouse_id)
    REFERENCES warehouses (warehouse_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE;
