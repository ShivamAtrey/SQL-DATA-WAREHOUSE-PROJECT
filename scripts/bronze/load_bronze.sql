/*
===============================================================================
BRONZE LAYER LOADING SCRIPT
===============================================================================
Purpose:
    Load CRM and ERP CSV files into the Bronze layer.

Features:
    1. Truncates existing Bronze tables.
    2. Imports CSV files using LOAD DATA LOCAL INFILE.
    3. Records individual table loading duration.
    4. Records the number of imported rows.
    5. Calculates total batch duration.
    6. Displays one consolidated result at the end.

WARNING:
    Existing Bronze table data will be permanently deleted
    before importing new data.

REQUIREMENTS:
    - MySQL 8.0
    - LOCAL INFILE enabled on client and server.
===============================================================================
*/


-- =========================================================
-- 1. INITIALIZATION
-- =========================================================

USE `DataWarehouse`;

-- Create temporary logging table
DROP TEMPORARY TABLE IF EXISTS `tmp_bronze_load_log`;

CREATE TEMPORARY TABLE `tmp_bronze_load_log` (
    `load_order` TINYINT UNSIGNED NOT NULL,
    `table_name` VARCHAR(100) NOT NULL,
    `rows_loaded` BIGINT UNSIGNED,
    `duration_seconds` DECIMAL(12,2),
    PRIMARY KEY (`load_order`)
);

-- Start total batch timer
SET @batch_start_time = NOW(6);


-- =========================================================
-- 2. CRM CUSTOMER INFORMATION
-- =========================================================

SET @start_time = NOW(6);

TRUNCATE TABLE `bronze_crm_cust_info`;

LOAD DATA LOCAL INFILE
'D:/SHIVAM/COURSES/alex the analyst - youtube/sql/data with baraa project files/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/cust_info.csv'
INTO TABLE `bronze_crm_cust_info`
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    `cst_id`,
    `cst_key`,
    `cst_firstname`,
    `cst_lastname`,
    `cst_marital_status`,
    `cst_gndr`,
    `cst_create_date`
);

SET @end_time = NOW(6);

INSERT INTO `tmp_bronze_load_log`
SELECT
    1,
    'bronze_crm_cust_info',
    COUNT(*),
    ROUND(
        TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000,
        2
    )
FROM `bronze_crm_cust_info`;


-- =========================================================
-- 3. CRM PRODUCT INFORMATION
-- =========================================================

SET @start_time = NOW(6);

TRUNCATE TABLE `bronze_crm_prd_info`;

LOAD DATA LOCAL INFILE
'D:/SHIVAM/COURSES/alex the analyst - youtube/sql/data with baraa project files/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/prd_info.csv'
INTO TABLE `bronze_crm_prd_info`
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    `prd_id`,
    `prd_key`,
    `prd_nm`,
    `prd_cost`,
    `prd_line`,
    `prd_start_dt`,
    `prd_end_dt`
);

SET @end_time = NOW(6);

INSERT INTO `tmp_bronze_load_log`
SELECT
    2,
    'bronze_crm_prd_info',
    COUNT(*),
    ROUND(
        TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000,
        2
    )
FROM `bronze_crm_prd_info`;


-- =========================================================
-- 4. CRM SALES DETAILS
-- =========================================================

SET @start_time = NOW(6);

TRUNCATE TABLE `bronze_crm_sales_details`;

LOAD DATA LOCAL INFILE
'D:/SHIVAM/COURSES/alex the analyst - youtube/sql/data with baraa project files/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/sales_details.csv'
INTO TABLE `bronze_crm_sales_details`
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    `sls_ord_num`,
    `sls_prd_key`,
    `sls_cust_id`,
    `sls_order_dt`,
    `sls_ship_dt`,
    `sls_due_dt`,
    `sls_sales`,
    `sls_quantity`,
    `sls_price`
);

SET @end_time = NOW(6);

INSERT INTO `tmp_bronze_load_log`
SELECT
    3,
    'bronze_crm_sales_details',
    COUNT(*),
    ROUND(
        TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000,
        2
    )
FROM `bronze_crm_sales_details`;


-- =========================================================
-- 5. ERP LOCATION INFORMATION
-- =========================================================

SET @start_time = NOW(6);

TRUNCATE TABLE `bronze_erp_loc_a101`;

LOAD DATA LOCAL INFILE
'D:/SHIVAM/COURSES/alex the analyst - youtube/sql/data with baraa project files/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/loc_a101.csv'
INTO TABLE `bronze_erp_loc_a101`
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    `cid`,
    `cntry`
);

SET @end_time = NOW(6);

INSERT INTO `tmp_bronze_load_log`
SELECT
    4,
    'bronze_erp_loc_a101',
    COUNT(*),
    ROUND(
        TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000,
        2
    )
FROM `bronze_erp_loc_a101`;


-- =========================================================
-- 6. ERP CUSTOMER INFORMATION
-- =========================================================

SET @start_time = NOW(6);

TRUNCATE TABLE `bronze_erp_cust_az12`;

LOAD DATA LOCAL INFILE
'D:/SHIVAM/COURSES/alex the analyst - youtube/sql/data with baraa project files/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/cust_az12.csv'
INTO TABLE `bronze_erp_cust_az12`
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    `cid`,
    `bdate`,
    `gen`
);

SET @end_time = NOW(6);

INSERT INTO `tmp_bronze_load_log`
SELECT
    5,
    'bronze_erp_cust_az12',
    COUNT(*),
    ROUND(
        TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000,
        2
    )
FROM `bronze_erp_cust_az12`;


-- =========================================================
-- 7. ERP PRODUCT CATEGORY INFORMATION
-- =========================================================

SET @start_time = NOW(6);

TRUNCATE TABLE `bronze_erp_px_cat_g1v2`;

LOAD DATA LOCAL INFILE
'D:/SHIVAM/COURSES/alex the analyst - youtube/sql/data with baraa project files/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/px_cat_g1v2.csv'
INTO TABLE `bronze_erp_px_cat_g1v2`
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    `id`,
    `cat`,
    `subcat`,
    `maintenance`
);

SET @end_time = NOW(6);

INSERT INTO `tmp_bronze_load_log`
SELECT
    6,
    'bronze_erp_px_cat_g1v2',
    COUNT(*),
    ROUND(
        TIMESTAMPDIFF(MICROSECOND, @start_time, @end_time) / 1000000,
        2
    )
FROM `bronze_erp_px_cat_g1v2`;


-- =========================================================
-- 8. TOTAL BATCH CALCULATION
-- =========================================================

SET @batch_end_time = NOW(6);

-- Step 1: Calculate total imported rows separately
SELECT COALESCE(SUM(rows_loaded), 0)
INTO @total_rows_loaded
FROM tmp_bronze_load_log;

-- Step 2: Calculate total batch duration
SET @total_duration_seconds =
    ROUND(
        TIMESTAMPDIFF(
            MICROSECOND,
            @batch_start_time,
            @batch_end_time
        ) / 1000000,
        2
    );

-- Step 3: Remove an existing summary row if present
DELETE FROM tmp_bronze_load_log
WHERE load_order = 7;

-- Step 4: Insert total batch summary
INSERT INTO tmp_bronze_load_log
(
    load_order,
    table_name,
    rows_loaded,
    duration_seconds
)
VALUES
(
    7,
    'TOTAL BATCH',
    @total_rows_loaded,
    @total_duration_seconds
);


-- =========================================================
-- 9. FINAL CONSOLIDATED REPORT
-- =========================================================

SELECT
    table_name AS Table_Name,
    rows_loaded AS Rows_Loaded,
    duration_seconds AS Duration_Seconds
FROM tmp_bronze_load_log
ORDER BY load_order;


-- =========================================================
-- END OF SCRIPT
-- =========================================================
