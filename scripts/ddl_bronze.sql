/*
===============================================================================
DDL Script: Create Bronze Tables
===============================================================================
Script Purpose:
    This script drops existing Bronze tables (if they exist)
    and recreates them with their original column structures.

    MySQL does not support nested schemas.
    Therefore, Bronze tables use the prefix 'bronze_'.

WARNING:
    Existing tables with these names will be permanently deleted,
    including all their data.
===============================================================================
*/

-- Select the DataWarehouse database
USE `DataWarehouse`;


-- =========================================================
-- 1. CRM Customer Information
-- =========================================================

DROP TABLE IF EXISTS `bronze_crm_cust_info`;

CREATE TABLE `bronze_crm_cust_info` (
    `cst_id`              INT,
    `cst_key`             VARCHAR(50),
    `cst_firstname`       VARCHAR(50),
    `cst_lastname`        VARCHAR(50),
    `cst_marital_status`  VARCHAR(50),
    `cst_gndr`            VARCHAR(50),
    `cst_create_date`     DATE
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;


-- =========================================================
-- 2. CRM Product Information
-- =========================================================

DROP TABLE IF EXISTS `bronze_crm_prd_info`;

CREATE TABLE `bronze_crm_prd_info` (
    `prd_id`       INT,
    `prd_key`      VARCHAR(50),
    `prd_nm`       VARCHAR(50),
    `prd_cost`     INT,
    `prd_line`     VARCHAR(50),
    `prd_start_dt` DATETIME,
    `prd_end_dt`   DATETIME
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;


-- =========================================================
-- 3. CRM Sales Details
-- =========================================================

DROP TABLE IF EXISTS `bronze_crm_sales_details`;

CREATE TABLE `bronze_crm_sales_details` (
    `sls_ord_num`  VARCHAR(50),
    `sls_prd_key`  VARCHAR(50),
    `sls_cust_id`  INT,
    `sls_order_dt` INT,
    `sls_ship_dt`  INT,
    `sls_due_dt`   INT,
    `sls_sales`    INT,
    `sls_quantity` INT,
    `sls_price`    INT
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;


-- =========================================================
-- 4. ERP Location Information
-- =========================================================

DROP TABLE IF EXISTS `bronze_erp_loc_a101`;

CREATE TABLE `bronze_erp_loc_a101` (
    `cid`    VARCHAR(50),
    `cntry`  VARCHAR(50)
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;


-- =========================================================
-- 5. ERP Customer Information
-- =========================================================

DROP TABLE IF EXISTS `bronze_erp_cust_az12`;

CREATE TABLE `bronze_erp_cust_az12` (
    `cid`    VARCHAR(50),
    `bdate`  DATE,
    `gen`    VARCHAR(50)
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;


-- =========================================================
-- 6. ERP Product Category Information
-- =========================================================

DROP TABLE IF EXISTS `bronze_erp_px_cat_g1v2`;

CREATE TABLE `bronze_erp_px_cat_g1v2` (
    `id`           VARCHAR(50),
    `cat`          VARCHAR(50),
    `subcat`       VARCHAR(50),
    `maintenance`  VARCHAR(50)
) ENGINE = InnoDB
  DEFAULT CHARACTER SET = utf8mb4
  COLLATE = utf8mb4_0900_ai_ci;


-- =========================================================
-- 7. Verify Created Tables
-- =========================================================

SHOW TABLES;

