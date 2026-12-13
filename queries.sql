-- Retail KPI Query Collection: five readable reports + reconciliation check.
-- Revenue is calculated as quantity * product unit_price.

-- 1. Overall sales KPI summary
SELECT
    COUNT(*) AS number_of_sales,
    SUM(s.quantity) AS units_sold,
    SUM(s.quantity * p.unit_price) AS total_revenue,
    ROUND(AVG(s.quantity * p.unit_price), 2) AS average_sale_value
FROM sales AS s
JOIN products AS p ON p.product_id = s.product_id;

-- 2. Revenue by product category
SELECT
    c.category_name,
    SUM(s.quantity) AS units_sold,
    SUM(s.quantity * p.unit_price) AS revenue
FROM categories AS c
LEFT JOIN products AS p ON p.category_id = c.category_id
LEFT JOIN sales AS s ON s.product_id = p.product_id
GROUP BY c.category_id, c.category_name
ORDER BY revenue DESC, c.category_name ASC;

-- 3. Product performance, including unsold products
SELECT
    p.product_name,
    COALESCE(SUM(s.quantity), 0) AS units_sold,
    COALESCE(SUM(s.quantity * p.unit_price), 0) AS revenue
FROM products AS p
LEFT JOIN sales AS s ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC, p.product_name ASC;

-- 4. Revenue by region, including missing region
SELECT
    COALESCE(s.region, 'Missing region') AS region_name,
    COUNT(s.sale_id) AS number_of_sales,
    SUM(s.quantity * p.unit_price) AS revenue
FROM sales AS s
JOIN products AS p ON p.product_id = s.product_id
GROUP BY s.region
ORDER BY revenue DESC, region_name ASC;

-- 5. Top three sales records.
-- sale_id ASC makes the order deterministic when revenue ties.
SELECT
    s.sale_id,
    p.product_name,
    s.quantity,
    p.unit_price,
    s.quantity * p.unit_price AS revenue,
    s.sale_date
FROM sales AS s
JOIN products AS p ON p.product_id = s.product_id
ORDER BY revenue DESC, s.sale_id ASC
LIMIT 3;

-- Reconciliation check: total from sale-level detail must equal overall KPI total.
SELECT
    (SELECT SUM(s.quantity * p.unit_price)
     FROM sales AS s JOIN products AS p ON p.product_id = s.product_id)
    AS revenue_from_sales,
    (SELECT SUM(category_revenue)
     FROM (
        SELECT SUM(s.quantity * p.unit_price) AS category_revenue
        FROM categories AS c
        LEFT JOIN products AS p ON p.category_id = c.category_id
        LEFT JOIN sales AS s ON s.product_id = p.product_id
        GROUP BY c.category_id
     ))
    AS revenue_from_category_totals;
