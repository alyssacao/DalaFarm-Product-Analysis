-- Create product table
CREATE TABLE products(
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(30),
    category VARCHAR(30),
    perishable BOOLEAN,
    shelf_life_days INT,
    cost_price FLOAT,
    unit_price FLOAT,
    supplier_id VARCHAR(10)
)
-- Create warehouse table
CREATE TABLE warehouses(
    warehouse_id VARCHAR(10) PRIMARY KEY,
    warehouse_name VARCHAR(30),
    location VARCHAR(50),
    capacity INT
)
-- Create inventory table
CREATE TABLE inventory(
	inventory_id VARCHAR(5) PRIMARY KEY,
	product_id VARCHAR(5) REFERENCES products(product_id),
	warehouse_id VARCHAR(5) REFERENCES warehouses(warehouse_id),
	stock_on_hand INT,
	restock_date DATE,
	expiry_date DATE
)
-- Create sales_orders table
CREATE TABLE sales_orders(
	order_id VARCHAR(5) PRIMARY KEY,
	order_date DATE,
	customer_id VARCHAR(5),
	channel VARCHAR(15),
	total_amount FLOAT,
	status VARCHAR(15)
)
-- Create sales_order_items table
CREATE TABLE sales_order_items(
	order_item_id VARCHAR(5) PRIMARY KEY,
	order_id VARCHAR(5) REFERENCES sales_orders(order_id),
	product_id VARCHAR(5) REFERENCES products(product_id),
	quantity INT,
	unit_price FLOAT,
	warehouse_id VARCHAR(5) REFERENCES warehouses(warehouse_id)
)
