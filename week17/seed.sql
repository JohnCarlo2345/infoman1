-- seed.sql
-- FICTIONAL TEST DATA ONLY
-- PASSWORDS ARE BCRYPT HASHES, NEVER PLAINTEXT

USE item_db;

INSERT IGNORE INTO users (username, password, role)
VALUES
('reader', '$2a$10$xxxxxxxxxxxxxxxxxxxxxx', 'READER'),
('manager', '$2a$10$xxxxxxxxxxxxxxxxxxxxxx', 'MANAGER');

INSERT IGNORE INTO items (name)
VALUES
('Sample Item 1'),
('Sample Item 2');