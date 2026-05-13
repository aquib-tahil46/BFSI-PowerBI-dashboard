-- ================================================
-- BFSI ANALYTICS DASHBOARD PROJECT
-- Author: Aquib Tahil
-- Date: 2026
-- Dataset: Synthetic BFSI Data (Banking, Financial
--          Services & Insurance)
-- Scenarios: Sales Trend | Revenue Decline |
--            Region Performance | Loan Default |
--            Customer Churn | Branch KPI |
--            Product Profitability
-- Tools: MySQL 8.0 + Power BI Desktop
-- GitHub: github.com/aquib-tahil46
-- ================================================


-- ================================================
-- SECTION 1: DATABASE SETUP
-- ================================================

CREATE DATABASE bfsi_demo;
USE bfsi_demo;


-- ================================================
-- SECTION 2: TABLE CREATION (STAR SCHEMA)
-- ================================================

-- Dimension: Branch
CREATE TABLE dim_branch (
    branch_id   INT PRIMARY KEY,
    branch_name VARCHAR(30),
    city        VARCHAR(20),
    target_kpi  INT
);

-- Dimension: Product
CREATE TABLE dim_product (
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(30),
    category     VARCHAR(20)
);

-- Dimension: Customer
CREATE TABLE dim_customer (
    customer_id   INT PRIMARY KEY,
    cust_name     VARCHAR(30),
    region        VARCHAR(20),
    segment       VARCHAR(15),
    tenure_months INT
);

-- Fact: Transactions
CREATE TABLE fact_transactions (
    txn_id      INT PRIMARY KEY,
    customer_id INT,
    product_id  INT,
    branch_id   INT,
    txn_date    DATE,
    amount      INT,
    cost        INT,
    loan_flag   TINYINT,
    defaulted   TINYINT,
    churned     TINYINT
);


-- ================================================
-- SECTION 3: INSERT DATA
-- ================================================

-- dim_branch: 5 branches across India
INSERT INTO dim_branch VALUES
(1, 'Alpha Branch',   'Mumbai',  500000),
(2, 'Beta Branch',    'Delhi',   450000),
(3, 'Gamma Branch',   'Kolkata', 400000),
(4, 'Delta Branch',   'Chennai', 420000),
(5, 'Epsilon Branch', 'Pune',    380000);

-- dim_product: 11 products across 5 categories
-- Note: product 11 has NULL category — intentional for data cleaning demo
INSERT INTO dim_product VALUES
(1,  'Home Loan',       'Loan'),
(2,  'Personal Loan',   'Loan'),
(3,  'Auto Loan',       'Loan'),
(4,  'Savings Account', 'Deposit'),
(5,  'Fixed Deposit',   'Deposit'),
(6,  'Credit Card',     'Card'),
(7,  'Debit Card',      'Card'),
(8,  'Term Insurance',  'Insurance'),
(9,  'Health Insurance','Insurance'),
(10, 'Mutual Fund',     'Investment'),
(11, 'Home Insurance',  NULL);          -- NULL for cleaning demo

-- dim_customer: 20 customers
-- Note: customer 14 has NULL region — intentional for data cleaning demo
INSERT INTO dim_customer VALUES
(1,  'Rahul Sharma',  'North', 'Retail', 24),
(2,  'Priya Singh',   'South', 'HNI',    60),
(3,  'Amit Das',      'East',  'SME',     8),
(4,  'Sunita Roy',    'West',  'Retail', 36),
(5,  'Vijay Kumar',   'North', 'HNI',    48),
(6,  'Neha Gupta',    'South', 'Retail',  5),
(7,  'Rajesh Mehta',  'East',  'SME',    18),
(8,  'Kavita Nair',   'West',  'Retail',  3),
(9,  'Suresh Patel',  'North', 'SME',    72),
(10, 'Divya Rao',     'South', 'HNI',    90),
(11, 'Arun Joshi',    'East',  'Retail',  6),
(12, 'Meena Pillai',  'West',  'SME',    42),
(13, 'Deepak Verma',  'North', 'Retail', 15),
(14, 'Pooja Iyer',    NULL,    'Retail',  4), -- NULL region for cleaning demo
(15, 'Sanjay Tiwari', 'East',  'HNI',    55),
(16, 'Anita Ghosh',   'West',  'Retail',  9),
(17, 'Ravi Bose',     'North', 'SME',    30),
(18, 'Lakshmi Menon', 'South', 'Retail',  7),
(19, 'Kiran Reddy',   'East',  'Retail',  2),
(20, 'Farhan Sheikh', 'West',  'HNI',    80);

-- fact_transactions: 26 transactions (Jan–Oct 2024)
INSERT INTO fact_transactions VALUES
(1,  1,  1,  1, '2024-01-10', 120000,  80000, 1, 0, 0),
(2,  2,  8,  2, '2024-01-15',  45000,  20000, 0, 0, 0),
(3,  3,  2,  3, '2024-02-01',  60000,  45000, 1, 1, 1),
(4,  4,  4,  4, '2024-02-10',  30000,  10000, 0, 0, 0),
(5,  5,  5,  5, '2024-02-20',  90000,  30000, 0, 0, 0),
(6,  6,  6,  1, '2024-03-05',  15000,   9000, 0, 0, 1),
(7,  7,  3,  2, '2024-03-12',  75000,  55000, 1, 1, 0),
(8,  8,  7,  3, '2024-03-18',   8000,   3000, 0, 0, 1),
(9,  9,  1,  4, '2024-04-02', 200000, 130000, 1, 0, 0),
(10, 10, 9,  5, '2024-04-15',  35000,  18000, 0, 0, 0),
(11, 11, 2,  1, '2024-04-20',  50000,  38000, 1, 1, 1),
(12, 12, 10, 2, '2024-05-01',  70000,  40000, 0, 0, 0),
(13, 13, 4,  3, '2024-05-10',  25000,   8000, 0, 0, 0),
(14, 14, 6,  4, '2024-05-18',  12000,   7000, 0, 0, 1),
(15, 15, 1,  5, '2024-06-01', 180000, 120000, 1, 0, 0),
(16, 16, 3,  1, '2024-06-10',  65000,  48000, 1, 1, 1),
(17, 17, 5,  2, '2024-06-22',  85000,  28000, 0, 0, 0),
(18, 18, 8,  3, '2024-07-05',  40000,  18000, 0, 0, 1),
(19, 19, 2,  4, '2024-07-14',  55000,  42000, 1, 1, 1),
(20, 20, 9,  5, '2024-07-20',  32000,  15000, 0, 0, 0),
(21, 1,  6,  1, '2024-08-01',  18000,  10000, 0, 0, 0),
(22, 5,  10, 2, '2024-08-12',  95000,  55000, 0, 0, 0),
(23, 9,  3,  3, '2024-08-25',  72000,  52000, 1, 0, 0),
(24, 10, 1,  4, '2024-09-04', 160000, 105000, 1, 0, 0),
(25, 15, 5,  5, '2024-09-15',  88000,  29000, 0, 0, 0),
(26, 14, 11, 3, '2024-10-05',  38000,  17000, 0, 0, 1);
-- Row 26: customer 14 (NULL region) + product 11 (NULL category) = double NULL demo


-- ================================================
-- SECTION 4: DATA QUALITY AUDIT & CLEANING
-- ================================================

-- Step 1: Audit — check all NULLs before cleaning
SELECT 'dim_customer - null region'      AS check_name, COUNT(*) AS null_count
FROM dim_customer WHERE region IS NULL
UNION ALL
SELECT 'dim_product - null category',     COUNT(*)
FROM dim_product WHERE category IS NULL
UNION ALL
SELECT 'fact_transactions - null amount', COUNT(*)
FROM fact_transactions WHERE amount IS NULL
UNION ALL
SELECT 'fact_transactions - null txn_date', COUNT(*)
FROM fact_transactions WHERE txn_date IS NULL;

-- Step 2: Fix NULLs — impute at SQL layer (not Power Query)
SET SQL_SAFE_UPDATES = 0;

UPDATE dim_customer
SET region = 'Unknown'
WHERE region IS NULL;

UPDATE dim_product
SET category = 'Uncategorized'
WHERE category IS NULL;

SET SQL_SAFE_UPDATES = 1;

-- Step 3: Verify — re-run audit (should return 0 for all)
SELECT 'dim_customer - null region'  AS check_name, COUNT(*) AS null_count
FROM dim_customer WHERE region IS NULL
UNION ALL
SELECT 'dim_product - null category', COUNT(*)
FROM dim_product WHERE category IS NULL;


-- ================================================
-- SECTION 5: VERIFY BASE DATA
-- ================================================

SELECT * FROM dim_branch;
SELECT * FROM dim_customer;
SELECT * FROM dim_product;
SELECT * FROM fact_transactions;

-- ================================================
-- SECTION 6: ANALYTICAL VIEWS
-- ================================================

-- View 1: Monthly revenue — powers Sales Trend + Revenue Decline visuals
CREATE VIEW vw_monthly_revenue AS
SELECT
    DATE_FORMAT(txn_date, '%Y-%m') AS month,
    SUM(amount)                    AS total_revenue,
    SUM(cost)                      AS total_cost,
    SUM(amount) - SUM(cost)        AS gross_profit
FROM fact_transactions
GROUP BY DATE_FORMAT(txn_date, '%Y-%m')
ORDER BY month;
SELECT * FROM vw_monthly_revenue;
-- View 2: Revenue by region — powers Region Performance visual
SELECT
    c.region,
    SUM(f.amount) AS total_revenue,
    COUNT(*)      AS txn_count
FROM fact_transactions f
JOIN dim_customer c ON f.customer_id = c.customer_id
GROUP BY c.region;

-- View 3: Loan default summary — powers Loan Default gauge
SELECT
    COUNT(*)                                    AS total_loans,
    SUM(defaulted)                              AS total_defaults,
    ROUND(SUM(defaulted) * 100.0 / COUNT(*), 1) AS default_rate_pct
FROM fact_transactions
WHERE loan_flag = 1;

-- View 4: Churn analysis — powers Customer Churn donut
SELECT
    COUNT(DISTINCT customer_id)                                        AS total_customer,
    SUM(churned)                                                       AS churned_count,
    ROUND(SUM(churned) * 100.0 / COUNT(DISTINCT customer_id), 1)      AS churn_rate_pct
FROM fact_transactions;

-- View 5: Branch KPI vs target — powers Branch KPI bar chart
SELECT
    b.branch_name,
    b.target_kpi,
    SUM(f.amount)                                   AS actual_revenue,
    ROUND(SUM(f.amount) * 100.0 / b.target_kpi, 1) AS achievement_pct
FROM fact_transactions f
JOIN dim_branch b ON f.branch_id = b.branch_id
GROUP BY b.branch_id, b.branch_name, b.target_kpi;

-- View 6: Product profitability — powers Product Profitability treemap
SELECT
    p.product_name,
    p.category,
    SUM(f.amount)                                              AS revenue,
    SUM(f.cost)                                               AS cost,
    SUM(f.amount) - SUM(f.cost)                               AS margin,
    ROUND((SUM(f.amount) - SUM(f.cost)) * 100.0
          / SUM(f.amount), 1)                                 AS margin_pct
FROM fact_transactions f
JOIN dim_product p ON f.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY margin_pct DESC;


-- ================================================
-- SECTION 7: VALIDATE ALL VIEWS
-- ================================================

SELECT * FROM vw_monthly_revenue;
SELECT * FROM vw_region_revenue;
SELECT * FROM vw_loan_defaults;
SELECT * FROM vw_churn;
SELECT * FROM vw_branch_kpi;
SELECT * FROM vw_product_profit;


-- ================================================
-- END OF SCRIPT
-- Author: Aquib Tahil | github.com/aquib-tahil46
-- ================================================