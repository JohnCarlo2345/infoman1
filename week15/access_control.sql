-- INFOMAN1 Week 15 — Access Control Template
-- REPLACE <PLACEHOLDERS> BEFORE RUNNING LOCALLY

-- Create restricted accounts
CREATE USER IF NOT EXISTS 'capstone_app'@'localhost'
IDENTIFIED BY '<LOCAL_APP_PASSWORD>';

CREATE USER IF NOT EXISTS 'capstone_report'@'localhost'
IDENTIFIED BY '<LOCAL_REPORT_PASSWORD>';

-- Grant application privileges
GRANT SELECT, INSERT, UPDATE, DELETE
ON infoman1_canteen.*
TO 'capstone_app'@'localhost';

-- Grant read-only reporting privileges
GRANT SELECT
ON infoman1_canteen.item_availability
TO 'capstone_report'@'localhost';

-- Verify
SHOW GRANTS FOR 'capstone_app'@'localhost';
SHOW GRANTS FOR 'capstone_report'@'localhost';

-- Revoke permission
-- REVOKE SELECT
-- ON infoman1_canteen.item_availability
-- FROM 'capstone_report'@'localhost';

-- Restore permission
-- GRANT SELECT
-- ON infoman1_canteen.item_availability
-- TO 'capstone_report'@'localhost';
