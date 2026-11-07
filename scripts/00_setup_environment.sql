-- =============================================================================
-- 00_SETUP_ENVIRONMENT
-- =============================================================================
-- Purpose:    Provision the necessary databases, warehouses, and sample data
--             to serve as the foundation for the Snowflake Notebooks tutorial.
-- =============================================================================

-- WARNING: this script uses CREATE OR REPLACE TABLE as a reset-to-sample-data step. It replaces the tables below,
-- so re-running it discards changes you made to them (Time Travel keeps the old version only while retention
-- allows). The database names carry the tutorial prefix NOTEBOOKS_, so it does not touch another tutorial's tables.

USE ROLE SYSADMIN;

-- 1. Create base DBs and Schemas
CREATE DATABASE IF NOT EXISTS NOTEBOOKS_ANALYTICS;
CREATE SCHEMA IF NOT EXISTS NOTEBOOKS_ANALYTICS.NOTEBOOKS;
CREATE SCHEMA IF NOT EXISTS NOTEBOOKS_ANALYTICS.STAGES;
CREATE SCHEMA IF NOT EXISTS NOTEBOOKS_ANALYTICS.MARTS;

-- 2. Create warehouses for computation
CREATE WAREHOUSE IF NOT EXISTS ANALYTICS_WH WITH WAREHOUSE_SIZE = 'XSMALL' AUTO_SUSPEND = 60 AUTO_RESUME = TRUE;
CREATE WAREHOUSE IF NOT EXISTS COMPUTE_WH WITH WAREHOUSE_SIZE = 'XSMALL' AUTO_SUSPEND = 60 AUTO_RESUME = TRUE;

-- 3. Create a stage for notebooks
CREATE STAGE IF NOT EXISTS NOTEBOOKS_ANALYTICS.STAGES.NOTEBOOK_STAGE;

-- 4. Create and populate Orders fact table for Snowpark profiling
CREATE OR REPLACE TABLE NOTEBOOKS_ANALYTICS.MARTS.FCT_ORDERS (
    ORDER_ID INT,
    CUSTOMER_ID INT,
    REGION VARCHAR,
    MONTH VARCHAR,
    TOTAL_AMOUNT NUMBER(10, 2)
);

INSERT INTO NOTEBOOKS_ANALYTICS.MARTS.FCT_ORDERS VALUES
    (101, 1, 'NA', '2026-01', 150.00),
    (102, 1, 'NA', '2026-01', 89.50),
    (103, 2, 'EMEA', '2026-02', 210.25),
    (104, 3, 'APAC', '2026-02', 95.00),
    (105, 1, 'NA', '2026-03', 120.00);
