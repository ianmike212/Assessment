-- ==========================================
-- IA_Preparation_IAN JOSEPH F GALUTIRA.sql
-- Part B: Data Cleaning and Preparation
-- ==========================================

-- 1. Create Clean Products Table (Standardize Case and Trim)
CREATE TABLE cleaned_products AS
SELECT 
    TRIM(product_id) AS product_id,
    TRIM(product_name) AS product_name,
    UPPER(TRIM(category)) AS category, -- Standardize to UPPERCASE
    unit_cost
FROM products;

-- 2. Create Clean Stores Table (Handle NULLs and Trim)
CREATE TABLE cleaned_stores AS
SELECT 
    TRIM(store_id) AS store_id,
    TRIM(store_name) AS store_name,
    COALESCE(NULLIF(TRIM(region), ''), 'Unknown') AS region -- Handle NULL/Blank regions
FROM stores;

-- 3. Create Clean Transactions Table (Remove Duplicates and Handle Blanks)
CREATE TABLE cleaned_transactions AS
SELECT DISTINCT -- Remove duplicate rows
    transaction_id,
    date,
    store_id,
    product_id,
    COALESCE(units, 0) AS units, -- Handle blank units
    unit_price,
    total_amount
FROM transactions
WHERE date LIKE '%/2025'; -- Robust filter for the year 2025 regardless of DD/MM/YYYY or MM/DD/YYYY format

-- 4. Final Join: Create One Analysis-Ready Dataset
-- This table is exported for Power BI analysis
CREATE TABLE final_joined_dataset AS
SELECT 
    t.transaction_id,
    t.date,
    s.store_name,
    s.region,
    p.product_name,
    p.category,
    t.units,
    t.unit_price,
    t.total_amount
FROM cleaned_transactions t
JOIN cleaned_products p ON t.product_id = p.product_id
JOIN cleaned_stores s ON t.store_id = s.store_id;

-- Summary View for Verification
SELECT * FROM final_joined_dataset LIMIT 10;
