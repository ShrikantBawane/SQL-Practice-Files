
CREATE DATABASE HAVING_CLAUSE;

CREATE TABLE Sales(OrderID INT PRIMARY KEY, CustomerName VARCHAR(100), Product VARCHAR(50), Quantity INT,
Price DECIMAL(10, 2), OrderDate DATE);

INSERT INTO sales() 
VALUES (1, 'John Doe', 'Laptop', 2, 800, '2023-08-01'),
(2, 'Jane Smith', 'Smartphone', 1, 600, '2023-08-03'),
(3, 'Alice Brown', 'Tablet', 3, 300, '2023-08-02'),
(4, 'Bob Johnson', 'Laptop', 1, 800, '2023-08-04'),
(5, 'Charlie Lee', 'Smartphone', 2, 600, '2023-08-01'),
(6, 'Diana Ross', 'Laptop', 1, 800, '2023-08-05'),
(7, 'Emily Clark', 'Tablet', 1, 300, '2023-08-03');

SELECT * FROM sales;

-- WHERE CLAUSE

SELECT * FROM sales
WHERE PRODUCT = "LAPTOP";  -- GETTING THE VALUES WHERE PRODUCT IS LAPTOP

SELECT * FROM SALES
WHERE PRODUCT = "LAPTOP" AND CUSTOMERNAME = "JOHN DOE";  -- WHERE CLAUSE USING AND OPERATOR

SELECT * FROM SALES
WHERE PRODUCT = "LAPTOP" OR CUSTOMERNAME = "JOHN DOE";  -- WHERE CLAUSE USING OR OPERATOR

SELECT * FROM sales
WHERE PRICE > 600 AND PRICE < 900;  -- WHERE CLAUSE USING COMPARISON OPERATOR

SELECT * FROM sales
WHERE PRODUCT NOT IN ("LAPTOP");  -- WHERE CLAUSE USING NOT IN OPERATOR

-- HAVING CLAUSE

-- WE CAN NOT USE WHERE CLAUSE WITH AGGREGATE FUNCTION SO WE HAVE HAVING CLAUSE TO USE WITH AGGREGATE FUNCTIONS

-- Q1.  Write a query to display each Product along with the total sales value for that product. 
--      The total sales value is calculated as the sum of Quantity * Price for each product.

SELECT PRODUCT, SUM(QUANTITY * PRICE) AS TOTAL_SALE_VALUE FROM sales
GROUP BY PRODUCT
HAVING SUM(QUANTITY * PRICE)

-- Q2  Write a query to find the names of customers who purchased more than one Laptop.

SELECT CUSTOMERNAME , SUM(QUANTITY) AS TOTAL_LAPTOP FROM sales
WHERE PRODUCT = "LAPTOP"
GROUP BY CUSTOMERNAME
HAVING SUM(QUANTITY)>1;

-- Q3   Write a query to calculate the average price at which each product was sold.
  
SELECT CUSTOMERNAME, AVG(PRICE) AS AVERAGE_PRICE FROM sales
GROUP BY CUSTOMERNAME
HAVING AVG(PRICE);