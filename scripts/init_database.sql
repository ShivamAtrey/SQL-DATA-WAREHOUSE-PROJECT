/*
=============================================================
Create Database and Data Warehouse Layers
=============================================================
Script Purpose:
    Drops and recreates the DataWarehouse database if it exists.

    MySQL does not support nested schemas inside a database.
    We will use table prefixes:
        bronze_
        silver_
        gold_

WARNING:
    This script permanently deletes the existing DataWarehouse
    database and all its data.
=============================================================
*/

-- Drop and recreate the DataWarehouse database
DROP DATABASE IF EXISTS `DataWarehouse`;

-- Create the DataWarehouse database
CREATE DATABASE `DataWarehouse`;

-- Switch to the DataWarehouse database
USE `DataWarehouse`;

-- Bronze, Silver and Gold will be represented
-- through table name prefixes.
