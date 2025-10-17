CREATE DATABASE ORDER_BY;

CREATE TABLE Sales (OrderID INT PRIMARY KEY, CustomerName VARCHAR(100), Product VARCHAR(50), Quantity INT,
Price DECIMAL(10, 2),OrderDate DATE);

INSERT INTO Sales() 
VALUES (1, 'John Doe', 'Laptop', 2, 800, '2023-08-01'),
(2, 'Jane Smith', 'Smartphone', 1, 600, '2023-08-03'),
(3, 'Alice Brown', 'Tablet', 3, 300, '2023-08-02'),
(4, 'Bob Johnson', 'Laptop', 1, 800, '2023-08-04'),
(5, 'Charlie Lee', 'Smartphone', 2, 600, '2023-08-01'),
(6, 'Diana Ross', 'Laptop', 1, 800, '2023-08-05'),
(7, 'Emily Clark', 'Tablet', 1, 300, '2023-08-03');

SELECT * FROM sales;

-- ORDER BY AND LIMIT

-- ORDER BY :- ORDER BY IS USED FOR TO ARRANGE THE ROWS IN ASCENDING OR DESCENDING ORDER

-- LIMIT :- LIMIT IS USED RESTRICT THE NUMBER OF ROWS RETURNED BY THE QUERY

-----------------------------------------------------------------------------------------------

-- Q1  Fetch the top 3 most expensive products from the Sales table.

SELECT * FROM sales
ORDER BY PRICE DESC
LIMIT 3;

-- Q2  Fetch the list of customers who ordered products, sorted by Product in ascending order, 
--     and then by OrderDate in descending order. Limit the results to 5 rows.

SELECT CUSTOMERNAME, PRODUCT, ORDERDATE FROM sales
ORDER BY PRODUCT ASC, ORDERDATE DESC
LIMIT 5;

-- Q3  Find the top 2 customers who spent the most money.

SELECT CUSTOMERNAME, SUM(QUANTITY * PRICE) AS TOTAL_SPEND FROM sales
GROUP BY CUSTOMERNAME
ORDER BY TOTAL_SPEND DESC
LIMIT 1;