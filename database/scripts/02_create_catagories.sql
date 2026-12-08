
-- =====================================================
-- Project : Product Catalogue
-- Script  : 02_create_categories.sql
-- Purpose : Create categories master table
-- Database: product_catalogue_db
-- =====================================================

-- Execute after connecting to product_catalogue_db.

CREATE TABLE IF NOT EXISTS categories (

    category_id BIGINT
        GENERATED ALWAYS AS IDENTITY
        PRIMARY KEY,

    category_name VARCHAR(100)
        NOT NULL
        UNIQUE,

    description TEXT,

    is_active BOOLEAN
        NOT NULL
        DEFAULT TRUE,

    created_at TIMESTAMPTZ
        NOT NULL
        DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- Verification: Inspect table columns
-- =====================================================

SELECT
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'categories'
ORDER BY ordinal_position;

-- =====================================================
-- Verification: Inspect constraints
-- =====================================================

SELECT
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'public'
  AND table_name = 'categories'
ORDER BY constraint_type;
