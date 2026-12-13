-- Retail KPI Query Collection
-- SQLite schema and synthetic sample data.
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name TEXT NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category_id INTEGER NOT NULL,
    unit_price INTEGER NOT NULL CHECK (unit_price >= 0),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    sale_date TEXT NOT NULL, -- ISO format: YYYY-MM-DD
    region TEXT,              -- NULL represents a missing region
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Home & Kitchen');

INSERT INTO products (product_id, product_name, category_id, unit_price) VALUES
(101, 'Wireless Mouse', 1, 650),
(102, 'USB Keyboard', 1, 950),
(103, 'Bluetooth Speaker', 1, 1800),
(201, 'Cotton T-Shirt', 2, 499),
(202, 'Denim Jeans', 2, 1299),
(203, 'Sports Jacket', 2, 2199),
(301, 'Water Bottle', 3, 299),
(302, 'Desk Lamp', 3, 899); -- Deliberately unsold product

INSERT INTO sales (sale_id, product_id, quantity, sale_date, region) VALUES
(1, 101, 3, '2026-11-01', 'South'),
(2, 102, 2, '2026-11-02', 'North'),
(3, 103, 1, '2026-11-03', 'East'),
(4, 201, 5, '2026-11-04', 'West'),
(5, 202, 2, '2026-11-05', 'South'),
(6, 203, 1, '2026-11-06', 'North'),
(7, 301, 4, '2026-11-07', 'East'),
(8, 101, 2, '2026-11-08', 'West'),
(9, 102, 3, '2026-11-09', 'South'),
(10, 201, 2, '2026-11-10', 'North'),
(11, 202, 1, '2026-11-11', NULL),
(12, 103, 2, '2026-11-12', 'West'),
(13, 301, 3, '2026-11-13', 'South'),
(14, 203, 2, '2026-11-14', 'East'),
(15, 101, 1, '2026-11-15', 'North');
