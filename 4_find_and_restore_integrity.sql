-- 1. Запрос, выявляющий записи с нарушением ссылочной целостности
SELECT p.*
FROM warehouses w
RIGHT JOIN placement p ON w.warehouse_id = p.warehouse_id
WHERE w.warehouse_id IS NULL;

-- 2. Удаляем некорректные записи из таблицы "Размещение"
DELETE FROM placement
WHERE warehouse_id NOT IN (SELECT warehouse_id FROM warehouses);

-- 3. Восстанавливаем ограничение внешнего ключа
ALTER TABLE placement
ADD CONSTRAINT fk_warehouse
    FOREIGN KEY (warehouse_id)
    REFERENCES warehouses (warehouse_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE;