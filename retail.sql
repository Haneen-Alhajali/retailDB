CREATE TABLE Customers (
  id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  email VARCHAR(100) UNIQUE,
  phone VARCHAR(20)
);

CREATE TABLE Products (
  id INT PRIMARY KEY,
  name VARCHAR(100),
  description TEXT,
  price DECIMAL(10,2),
  stock INT
);

CREATE TABLE Orders (
  id INT PRIMARY KEY,
  date DATETIME,
  customer_id INT,
  FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE OrderItems (
  order_id INT,
  product_id INT,
  amount INT,
  price_at_purchase DECIMAL(10,2),
  PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Discounts (
  id INT PRIMARY KEY,
  product_id INT,
  discount_percentage DECIMAL(5,2),
  start_date DATETIME,
  end_date DATETIME,
  FOREIGN KEY (product_id) REFERENCES Products(id)
);