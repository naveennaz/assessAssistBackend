-- ============================================================================
-- Setup MySQL User and Database for Assessment Assistant
-- Run this script as MySQL root user
-- ============================================================================

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS assess_assist_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create user if it doesn't exist (for MySQL 8.0+)
CREATE USER IF NOT EXISTS 'assessAssist'@'localhost' IDENTIFIED BY 'assess123';
CREATE USER IF NOT EXISTS 'assessAssist'@'%' IDENTIFIED BY 'assess123';

-- Grant all privileges on the database to the user
GRANT ALL PRIVILEGES ON assess_assist_db.* TO 'assessAssist'@'localhost';
GRANT ALL PRIVILEGES ON assess_assist_db.* TO 'assessAssist'@'%';

-- Flush privileges to apply changes
FLUSH PRIVILEGES;

-- Confirm the setup
SELECT user, host FROM mysql.user WHERE user = 'assessAssist';
SHOW GRANTS FOR 'assessAssist'@'localhost';

-- Switch to the database
USE assess_assist_db;

-- Show current database
SELECT DATABASE();