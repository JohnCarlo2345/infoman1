-- views.sql
-- Example joined report / summary view

USE item_db;

CREATE OR REPLACE VIEW vw_item_summary AS
SELECT
    id,
    name
FROM items;