
-- =====================================================
-- Project : Product Catalogue
-- Script  : 01_create_database.sql
-- Purpose : Create the application database
-- PostgreSQL Version: 18+
-- =====================================================

-- Execute this script while connected to the
-- default 'postgres' database.

CREATE DATABASE product_catalogue_db;

-- Verification
SELECT
    datname AS database_name
FROM pg_database
WHERE datname = 'product_catalogue_db';
