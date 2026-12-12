-- VoltBit Electronics database learning scaffold
-- Review and understand this file with your instructor/team before using it.
-- MySQL 8.0+ / MariaDB compatible in typical XAMPP installations.

CREATE DATABASE IF NOT EXISTS voltbit_store
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE voltbit_store;

CREATE TABLE categories (
    category_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_id INT UNSIGNED NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    emoji VARCHAR(16),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_products_category
      FOREIGN KEY (category_id) REFERENCES categories(category_id)
      ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_products_price CHECK (price >= 0)
) ENGINE=InnoDB;

-- Guest checkout is assumed because the current front end has no login.
-- The backend teammate must add a checkout form and collect these details
-- before creating an order. Keep the fields nullable until that is implemented.
CREATE TABLE orders (
    order_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    customer_name VARCHAR(120) NULL,
    customer_email VARCHAR(190) NULL,
    customer_phone VARCHAR(30) NULL,
    shipping_address TEXT NULL,
    order_status ENUM('pending','confirmed','processing','shipped','completed','cancelled')
      NOT NULL DEFAULT 'pending',
    total_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT chk_orders_total CHECK (total_amount >= 0)
) ENGINE=InnoDB;

CREATE TABLE order_items (
    order_item_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    order_id BIGINT UNSIGNED NOT NULL,
    product_id INT UNSIGNED NOT NULL,
    quantity INT UNSIGNED NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_items_order
      FOREIGN KEY (order_id) REFERENCES orders(order_id)
      ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_items_product
      FOREIGN KEY (product_id) REFERENCES products(product_id)
      ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_items_quantity CHECK (quantity > 0),
    CONSTRAINT chk_items_price CHECK (unit_price >= 0),
    CONSTRAINT uq_order_product UNIQUE (order_id, product_id)
) ENGINE=InnoDB;

INSERT INTO categories (category_name) VALUES
('Boards'), ('Sensors'), ('Components'), ('Tools');

INSERT INTO products (category_id, product_name, description, price, emoji) VALUES
((SELECT category_id FROM categories WHERE category_name='Boards'),
 'Arduino Uno R3', 'Classic ATmega328P board for learning and prototyping.', 24.00, '🔌'),
((SELECT category_id FROM categories WHERE category_name='Boards'),
 'ESP32 DevKit', 'Dual-core with built-in Wi-Fi and Bluetooth.', 9.50, '📡'),
((SELECT category_id FROM categories WHERE category_name='Boards'),
 'Single-Board Computer 4GB', 'Pocket Linux computer for projects and servers.', 59.00, '🖥️'),
((SELECT category_id FROM categories WHERE category_name='Sensors'),
 'DHT22 Temp/Humidity', 'Accurate digital temperature and humidity sensor.', 6.80, '🌡️'),
((SELECT category_id FROM categories WHERE category_name='Sensors'),
 'HC-SR04 Ultrasonic', 'Distance sensing from 2 cm to 4 m.', 3.20, '📏'),
((SELECT category_id FROM categories WHERE category_name='Sensors'),
 'DS3231 RTC Module', 'Precise real-time clock with battery backup.', 4.50, '⏰'),
((SELECT category_id FROM categories WHERE category_name='Components'),
 'Resistor Kit (600 pcs)', '30 common values, 1/4W, neatly organized.', 7.90, '🧱'),
((SELECT category_id FROM categories WHERE category_name='Components'),
 'LED Assortment (300 pcs)', '5mm and 3mm LEDs in assorted colors.', 8.40, '💡'),
((SELECT category_id FROM categories WHERE category_name='Components'),
 '7-Segment Display', 'Common cathode single-digit red display.', 1.90, '🔢'),
((SELECT category_id FROM categories WHERE category_name='Tools'),
 'Breadboard 830 pts', 'Solderless breadboard with power rails.', 5.50, '🍞'),
((SELECT category_id FROM categories WHERE category_name='Tools'),
 'Digital Multimeter', 'Voltage, current, resistance and continuity.', 19.00, '📟'),
((SELECT category_id FROM categories WHERE category_name='Tools'),
 'Soldering Iron 60W', 'Adjustable temperature with fine tip.', 21.00, '🔥');

-- Quick verification queries
SELECT c.category_name, p.product_name, p.price
FROM categories AS c
JOIN products AS p ON p.category_id = c.category_id
ORDER BY c.category_name, p.product_name;

-- When creating an order, the PHP backend should use a transaction:
-- 1) INSERT into orders
-- 2) INSERT each item into order_items using the current product price
-- 3) Calculate/store total_amount from the inserted order_items
-- 4) COMMIT; ROLLBACK if any step fails.
-- Use prepared statements for all values. Never trust a total sent by the browser.
