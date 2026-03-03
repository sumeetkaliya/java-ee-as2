-- Fashion Store Database Schema

-- Create database
CREATE DATABASE IF NOT EXISTS fashion_store;
USE fashion_store;

-- User Master Table
CREATE TABLE user_master (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) NOT NULL,
    login_id VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    password_question VARCHAR(255),
    password_answer VARCHAR(255),
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    pin VARCHAR(10),
    birthday DATE,
    role VARCHAR(20) DEFAULT 'CUSTOMER'
);

-- Category Master Table
CREATE TABLE category_master (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INT,
    FOREIGN KEY (parent_category_id) REFERENCES category_master(category_id) ON DELETE SET NULL
);

-- Product Master Table
CREATE TABLE product_master (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(200) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    unit VARCHAR(50) NOT NULL,
    discount DECIMAL(5, 2) DEFAULT 0,
    image VARCHAR(500),
    category_id INT,
    stock INT DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES category_master(category_id) ON DELETE SET NULL
);

-- Order Master Table
CREATE TABLE order_master (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    order_datetime DATETIME NOT NULL,
    session_id VARCHAR(100),
    payment_mode VARCHAR(50),
    tax DECIMAL(10, 2),
    total_amount DECIMAL(10, 2) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'PENDING',
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES user_master(user_id) ON DELETE CASCADE
);

-- Order Details Table
CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    product_price DECIMAL(10, 2) NOT NULL,
    discount DECIMAL(5, 2) DEFAULT 0,
    quantity INT DEFAULT 1,
    FOREIGN KEY (order_id) REFERENCES order_master(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES product_master(product_id) ON DELETE CASCADE
);

-- Session Tracker Table (for visitor tracking)
CREATE TABLE session_tracker (
    id INT PRIMARY KEY AUTO_INCREMENT,
    session_id VARCHAR(100) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample admin user (password: admin123)
INSERT INTO user_master (username, login_id, password, email, role) 
VALUES ('Admin User', 'admin', 'admin123', 'admin@fashionstore.com', 'ADMIN');

-- Insert sample categories
INSERT INTO category_master (category_name, parent_category_id) VALUES
('Men', NULL),
('Women', NULL),
('Kids', NULL),
('Accessories', NULL);

INSERT INTO category_master (category_name, parent_category_id) VALUES
('Men Shirts', 1),
('Men Pants', 1),
('Women Dresses', 2),
('Women Tops', 2),
('Kids Wear', 3);

-- Insert sample products
INSERT INTO product_master (product_name, price, unit, discount, image, category_id, stock) VALUES
('Classic White Shirt', 1299.00, 'piece', 10, 'https://via.placeholder.com/300x400?text=White+Shirt', 5, 50),
('Blue Denim Jeans', 1999.00, 'piece', 15, 'https://via.placeholder.com/300x400?text=Denim+Jeans', 6, 30),
('Floral Summer Dress', 2499.00, 'piece', 20, 'https://via.placeholder.com/300x400?text=Summer+Dress', 7, 25),
('Casual Cotton Top', 899.00, 'piece', 5, 'https://via.placeholder.com/300x400?text=Cotton+Top', 8, 40),
('Kids T-Shirt', 499.00, 'piece', 10, 'https://via.placeholder.com/300x400?text=Kids+Tshirt', 9, 60),
('Leather Belt', 599.00, 'piece', 0, 'https://via.placeholder.com/300x400?text=Leather+Belt', 4, 100),
('Designer Handbag', 3999.00, 'piece', 25, 'https://via.placeholder.com/300x400?text=Handbag', 4, 15),
('Sports Shoes', 2999.00, 'pair', 30, 'https://via.placeholder.com/300x400?text=Sports+Shoes', 4, 20);
