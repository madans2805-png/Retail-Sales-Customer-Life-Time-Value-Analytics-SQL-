CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    join_date DATE
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    order_status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers VALUES 
(101, 'Aditi Sharma', 'Bengaluru', '2025-01-10'),
(102, 'Rahul Nair', 'Mumbai', '2025-02-15'),
(103, 'Vijay Kumar', 'Bengaluru', '2025-03-01'),
(104, 'Sanya Gupta', 'Delhi', '2025-03-05');

INSERT INTO Products VALUES 
(1, 'Wireless Mouse', 'Electronics', 1200.00),
(2, 'Mechanical Keyboard', 'Electronics', 4500.00),
(3, 'Office Chair', 'Furniture', 8500.00),
(4, 'Desk Lamp', 'Furniture', 1500.00);

INSERT INTO Orders VALUES 
(5001, 101, 1, '2026-01-15', 1, 'Delivered'),
(5002, 101, 2, '2026-01-20', 1, 'Delivered'),
(5003, 102, 3, '2026-02-10', 1, 'Delivered'),
(5004, 103, 1, '2026-03-05', 2, 'Shipped'),
(5005, 104, 4, '2026-03-10', 1, 'Delivered'),
(5006, 101, 4, '2026-03-12', 3, 'Delivered');

SELECT 
    c.customer_name,
    c.city,
    COUNT(o.order_id) AS total_orders,
    SUM(p.price * o.quantity) AS total_revenue,
    RANK() OVER (PARTITION BY c.city ORDER BY SUM(p.price * o.quantity) DESC) AS city_rank
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Products p ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_name, c.city;