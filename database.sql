-- FARM_MANAGEMENT_SYSTEM DATABASE


CREATE DATABASE IF NOT EXISTS farm_management;

USE farm_management;


-- 1. USERS TABLE
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'farmer',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 2. CROPS TABLE
CREATE TABLE crops(
    crop_id INT AUTO_INCREMENT PRIMARY KEY,
    crop_name VARCHAR(100) NOT NULL,
    variety VARCHAR(100),
    season VARCHAR(50),
    planting_date DATE,
    harvest_date DATE,
    expected_yield DECIMAL (10,2),
    status VARCHAR(30) DEFAULT 'Planned',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- 3. FIELDS TABLE
CREATE TABLE fields(
    field_id INT AUTO_INCREMENT PRIMARY KEY,
    field_name VARCHAR(100) NOT NULL,
    area DECIMAL(10,2) NOT NULL,
    location VARCHAR(250),
    soil_type VARCHAR(100),
    crop_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (crop_id)
    REFERENCES crops(crop_id)
    ON DELETE SET NULL
);



--4. INVENTORY TABLE
CREATE TABLE inventory(
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    quantity DECIMAL(10,2) NOT NULL DEFAULT 0,
    category VARCHAR(50),
    unit VARCHAR(30),
    unit_price DECIMAL(10,2) DEFAULT 0,
    supplier VARCHAR(100),
    purchase_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



--5. EXPENSES TABLE
CREATE TABLE expenses(
    expense_id INT AUTO_INCREMENT PRIMARY KEY,
    expense_type VARCHAR(100) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    expense_date DATE NOT NULL,
    description TEXT,
    field_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(field_id)
    REFERENCES fields(field_id)
    ON DELETE SET NULL
);



--6. SALES TABLE
CREATE TABLE sales(
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    total_amount DECIMAL(10,2) NOT NULL,
    sale_date DATE NOT NULL,
    payment_method VARCHAR(50),
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



SHOW TABLES;


USE farm_management;

INSERT INTO crops
(crop_name, variety, season, expected_yield, status)
VALUES
('Rice', 'Basmati','Summer', 1500, 'Growing'),
('Wheat', 'Local Wheat','Winter', 1000, 'Planned'),
('Maize', 'Yellow Maize','Summer', 900, 'Growing');


INSERT INTO fields
(field_name, area, location, soil_type, crop_id)
VALUES
('Field A', 2.5, 'Kathmandu', 'Loamy', 1),
('Field B', 3.1, 'Bhaktapur', 'Clay', 2);


INSERT INTO inventory
(item_name, category, quantity, unit, unit_price)
VALUES
('Fertilizer', 'Fertilizer', 50, 'kg', 100),
('Rice seeds', 'Seeds', 30, 'kg', 150),
('Pesticide', 'Pesticide', 10, 'litre', 300);


INSERT INTO expenses
(expense_type, amount, expense_date, description, field_id)
VALUES
('Fertilizer Purchase', 50, '2026-12-08', 'Purchased fertilizer for Field A', 1);