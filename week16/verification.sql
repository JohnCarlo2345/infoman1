-- ==========================================
-- INFOMAN1 Week 16 — Verification SQL
-- ==========================================

-- ===== SETUP =====
DROP DATABASE IF EXISTS test_db_infoman1;
CREATE DATABASE test_db_infoman1;
USE test_db_infoman1;

CREATE TABLE category (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE item (
    id INT PRIMARY KEY AUTO_INCREMENT,
    code VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category_id INT,
    available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (category_id) REFERENCES category(id) ON DELETE RESTRICT
);

DROP USER IF EXISTS test_reader@localhost;
CREATE USER test_reader@localhost IDENTIFIED BY 'ReaderPass123!';
GRANT SELECT ON test_db_infoman1.* TO test_reader@localhost;
FLUSH PRIVILEGES;

INSERT INTO category (id, name) VALUES (1, 'Electronics'), (2, 'Stationery');
INSERT INTO item (id, code, name, price, category_id, available) 
VALUES (1, 'ITM001', 'Wireless Mouse', 450.00, 1, TRUE),
       (2, 'ITM002', 'Notebook A4', 85.50, 2, TRUE);

-- ===== TEST CASES =====
-- Test 1: Valid Create
INSERT INTO item (code, name, price, category_id) VALUES ('ITM003', 'Pen Set', 120.00, 2);
SELECT * FROM item WHERE code='ITM003';

-- Test 2: Read List & Detail
SELECT * FROM item;
SELECT * FROM item WHERE id=1;

-- Test 3: Valid Update
UPDATE item SET price=425.00 WHERE code='ITM001';
SELECT price FROM item WHERE code='ITM001';

-- Test 4: Valid Delete
DELETE FROM item WHERE code='ITM003';
SELECT * FROM item WHERE code='ITM003';

-- Test 5: Missing Required Field
INSERT INTO item (code, price, category_id) VALUES ('ITM004', 99.00, 1);

-- Test 6: Duplicate Unique Value
INSERT INTO item (code, name, price, category_id) VALUES ('ITM001', 'Duplicate Test', 100.00, 1);

-- Test 7: Invalid Foreign Key
INSERT INTO item (code, name, price, category_id) VALUES ('ITM005', 'Bad Category Test', 50.00, 999);

-- Test 8: Joined Report
SELECT c.id, c.name, COUNT(i.id) AS item_count
FROM category c
LEFT JOIN item i ON i.category_id = c.id AND i.available = TRUE
GROUP BY c.id, c.name
ORDER BY c.id;

-- Test 9: Successful Transaction
START TRANSACTION;
INSERT INTO category (name) VALUES ('Furniture');
INSERT INTO item (code, name, price, category_id) VALUES ('ITM006', 'Office Chair', 2500.00, LAST_INSERT_ID());
COMMIT;
SELECT c.name, i.code, i.name AS item_name FROM category c LEFT JOIN item i ON c.id=i.category_id WHERE c.name='Furniture';

-- Test 10: Transaction Rollback
START TRANSACTION;
INSERT INTO category (name) VALUES ('TempCat');
SELECT * FROM category;
INSERT INTO category (name) VALUES ('Electronics');
ROLLBACK;
SELECT * FROM category;

-- Test 13: Empty Record
SELECT * FROM item WHERE code='INVALID999';

-- EXPLAIN & Index
EXPLAIN SELECT c.id, c.name, COUNT(i.id) AS item_count
FROM category c
LEFT JOIN item i ON i.category_id = c.id AND i.available = TRUE
GROUP BY c.id, c.name;

CREATE INDEX idx_item_category ON item(category_id);
SHOW INDEX FROM item;
