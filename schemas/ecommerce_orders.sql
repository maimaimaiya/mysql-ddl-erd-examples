-- E-Commerce Orders System (5 tables, MySQL 8.0+)
-- Covers customers, products, orders, order_items (composite PK), and payments

CREATE TABLE customers (
  customer_id INT PRIMARY KEY AUTO_INCREMENT,
  email VARCHAR(160) NOT NULL UNIQUE,
  full_name VARCHAR(120) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
  product_id INT PRIMARY KEY AUTO_INCREMENT,
  sku VARCHAR(40) NOT NULL UNIQUE,
  name VARCHAR(180) NOT NULL,
  unit_price_cents INT NOT NULL,
  stock_qty INT NOT NULL DEFAULT 0,
  CHECK (unit_price_cents >= 0),
  CHECK (stock_qty >= 0)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  status ENUM('pending', 'paid', 'shipped', 'cancelled') NOT NULL DEFAULT 'pending',
  total_cents INT NOT NULL DEFAULT 0,
  placed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT,
  INDEX idx_orders_customer_date (customer_id, placed_at)
);

CREATE TABLE order_items (
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  unit_price_cents INT NOT NULL,
  PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT,
  CHECK (quantity > 0)
);

CREATE TABLE payments (
  payment_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT NOT NULL,
  provider VARCHAR(40) NOT NULL,
  amount_cents INT NOT NULL,
  status ENUM('authorized', 'captured', 'refunded', 'failed') NOT NULL,
  paid_at DATETIME NULL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE RESTRICT,
  CHECK (amount_cents >= 0)
);
