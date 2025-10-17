
CREATE DATABASE ORDER_GROUP_LIMIT;

CREATE TABLE SALE(OrderID INT PRIMARY KEY, CustomerName VARCHAR(100), Product VARCHAR(50), Quantity INT,
Price DECIMAL(10, 2), OrderDate DATE);

INSERT INTO sale()
VALUES (1, 'John Doe', 'Laptop', 2, 800, '2023-08-01'),
(2, 'Jane Smith', 'Smartphone', 1, 600, '2023-08-03'),
(3, 'Alice Brown', 'Tablet', 3, 300, '2023-08-02'),
(4, 'Bob Johnson', 'Laptop', 1, 800, '2023-08-04'),
(5, 'Charlie Lee', 'Smartphone', 2, 600, '2023-08-01'),
(6, 'Diana Ross', 'Laptop', 1, 800, '2023-08-05'),
(7, 'Emily Clark', 'Tablet', 1, 300, '2023-08-03');

SELECT * FROM sale;

-- ORDER BY

SELECT CUSTOMERNAME FROM sale
ORDER BY CUSTOMERNAME ASC;           -- FOR ARRANGE THE COLUMN IN ASCENDING ORDER

SELECT CUSTOMERNAME FROM sale
ORDER BY CUSTOMERNAME DESC;           -- FOR ARRANGE THE COLUMN IN DESCENDING ORDER

SELECT CUSTOMERNAME FROM sale
ORDER BY CUSTOMERNAME;           -- FOR ARRANGE THE COLUMN IN ASCENDING ORDER BECAUSE BY DEFAULT IT IS ASCENDING ORDER

-- GROUP BY

SELECT MIN(CustomerName) AS CustomerName, Product AS Product_Name
FROM Sale
GROUP BY Product         -- GROUP BY IS USED FOR TO GROUPING THE SAME ROWS
ORDER BY CustomerName;

-- LIMIT

SELECT * FROM sale; 

SELECT MIN(CustomerName) AS CustomerName, Product
FROM Sale
GROUP BY Product
ORDER BY CustomerName
LIMIT 2;                 -- LIMIT IS USED FOR TO LIMIT THE ROWS