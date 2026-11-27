ALTER TABLE placement DROP CONSTRAINT fk_warehouse;

INSERT INTO placement (warehouse_id, product_code, packages_count, shipment_date, weight, is_received) VALUES
(99, 3001, 40, '2026-11-01', 750.00, TRUE),
(100, 3002, 25, '2026-11-05', 420.50, FALSE);