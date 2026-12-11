-- Application runtime user (restricted)
CREATE USER IF NOT EXISTS 'app_user'@'localhost' IDENTIFIED BY 'sanitized_password';
GRANT SELECT, INSERT, UPDATE, DELETE ON infoman1_finals.* TO 'app_user'@'localhost';

-- Read‑only report user
CREATE USER IF NOT EXISTS 'report_user'@'localhost' IDENTIFIED BY 'sanitized_password';
GRANT SELECT ON infoman1_finals.* TO 'report_user'@'localhost';
