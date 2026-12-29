CREATE DATABASE npci_db;
USE npci_db;
SHOW TABLES;

DESCRIBE downtime_stats;

SELECT *
FROM downtime_stats
LIMIT 10;

SELECT COUNT(*) AS total_records
FROM downtime_stats;

SELECT *
FROM downtime_stats
WHERE downtime IS NULL;

SELECT *
FROM your_transaction_table
ORDER BY transaction_value DESC
LIMIT 10;

USE npci_db;

SHOW TABLES;