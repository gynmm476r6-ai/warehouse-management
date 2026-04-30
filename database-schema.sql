-- Tạo database
CREATE DATABASE IF NOT EXISTS warehouse_system;
USE warehouse_system;

-- Bảng role
CREATE TABLE IF NOT EXISTS role (
    Role_ID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    permission VARCHAR(100)
);

-- Bảng users
CREATE TABLE IF NOT EXISTS users (
    User_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100),
    password VARCHAR(100),
    employee_name VARCHAR(100),
    last_login DATETIME,
    Role_ID INT,
    FOREIGN KEY (Role_ID) REFERENCES role(Role_ID)
);

-- Bảng supplier
CREATE TABLE IF NOT EXISTS supplier (
    SupplierID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(20),
    address VARCHAR(200),
    contact_name VARCHAR(100)
);

-- Bảng customer
CREATE TABLE IF NOT EXISTS customer (
    Customer_ID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(20),
    contact_name VARCHAR(100),
    shipping_address VARCHAR(200),
    address VARCHAR(200)
);

-- Bảng product_category
CREATE TABLE IF NOT EXISTS product_category (
    Category_ID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    parent_category_id INT
);

-- Bảng product
CREATE TABLE IF NOT EXISTS product (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    sku VARCHAR(100),
    name VARCHAR(100),
    description TEXT,
    supplier_id INT,
    Category_ID INT,
    reorder_level INT,
    length DECIMAL(10,2),
    width DECIMAL(10,2),
    height DECIMAL(10,2),
    weight DECIMAL(10,2),
    unit_of_measure VARCHAR(50),
    FOREIGN KEY (supplier_id) REFERENCES supplier(SupplierID),
    FOREIGN KEY (Category_ID) REFERENCES product_category(Category_ID)
);

-- Bảng location
CREATE TABLE IF NOT EXISTS location (
    LocationID INT PRIMARY KEY AUTO_INCREMENT,
    aisle VARCHAR(50),
    rack VARCHAR(50),
    bin VARCHAR(50),
    zone VARCHAR(50),
    status VARCHAR(50),
    MaxWeight DECIMAL(10,2),
    MaxVolume DECIMAL(10,2),
    WarehouseID INT
);

-- Bảng inventory
CREATE TABLE IF NOT EXISTS inventory (
    Inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    ProductID INT,
    LocationID INT,
    Quantity_on_hand INT,
    quantity_allocated INT,
    lot_number VARCHAR(100),
    expiration_date DATE,
    status VARCHAR(50)
);

-- Bảng shipping
CREATE TABLE IF NOT EXISTS shipping (
    Shipping_ID INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    carrier VARCHAR(100),
    tracking_number VARCHAR(100),
    Shipment_date DATE,
    status VARCHAR(50)
);

-- Bảng stock_transaction
CREATE TABLE IF NOT EXISTS stock_transaction (
    Transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    Inventory_id INT,
    transaction_type VARCHAR(50),
    quantity INT,
    transaction_date DATE,
    manager_user_id INT
);

-- ========== DỮ LIỆU MẪU ==========

INSERT IGNORE INTO role (Role_ID, name, permission) VALUES (1, 'ROLE_ADMIN', 'ALL');
INSERT IGNORE INTO users (username, password, employee_name, Role_ID) VALUES ('admin', '123456', 'Administrator', 1);
INSERT IGNORE INTO supplier (SupplierID, name, email, phone, address, contact_name) VALUES
(1, 'ABC Company', 'abc@abc.com', '0987654321', 'Hanoi', 'Nguyen Van A'),
(2, 'XYZ Corp', 'xyz@xyz.com', '0912345678', 'HCMC', 'Tran Thi B');
INSERT IGNORE INTO product_category (Category_ID, name, parent_category_id) VALUES
(1, 'Electronics', NULL),
(2, 'Accessories', 1);
INSERT IGNORE INTO product (ProductID, sku, name, description, supplier_id, Category_ID, reorder_level) VALUES
(1, 'SP001', 'Laptop Dell XPS', 'High-end laptop', 1, 1, 5),
(2, 'SP002', 'Logitech Mouse', 'Wireless mouse', 1, 2, 10),
(3, 'SP003', 'Mechanical Keyboard', 'RGB mechanical keyboard', 2, 2, 8);