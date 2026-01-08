/*
Question 1 : Explain the fundamental differences between DDL, DML, and DQL
commands in SQL. Provide one example for each type of command.
ANSWER 1: DDL (Data Definition Language):
DDL commands are used to define, create, modify, and delete the structure of database objects such as tables, schemas, indexes, and views. 
These commands deal with the database structure, not the actual data stored inside the tables. 
DDL commands permanently change the database schema, and their effects are automatically committed.

*/

-- Creating database for company records
CREATE DATABASE companydb;

-- Selecting the database
USE companydb;

/*
Question 2 : What is the purpose of SQL constraints? Name and describe three common types
of constraints, providing a simple scenario where each would be useful.
ANSWER 2:
Purpose of SQL Constraints:
SQL constraints are used to enforce rules on table columns to maintain data integrity, accuracy, and consistency in a database. In a company database, constraints ensure that employee and department data follows business rules and prevents invalid or duplicate entries.

1️ PRIMARY KEY Constraint
The PRIMARY KEY constraint uniquely identifies each record in a table. It does not allow duplicate or NULL values. Each table can have only one primary key.
Company Scenario:
In the Employees table, each employee must have a unique employee ID.

2️ NOT NULL Constraint
The NOT NULL constraint ensures that a column must always have a value and cannot be left empty.
Company Scenario:
Every employee must have a name, so the employee name column should not be NULL.

3️ UNIQUE Constraint
The UNIQUE constraint ensures that all values in a column are different.
Company Scenario:
Each employee in a company should have a unique email ID.

*/

-- Creating Employees table with constraints
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,            -- PRIMARY KEY constraint
    EmpEmail VARCHAR(100) UNIQUE,     -- UNIQUE constraint
    EmpName VARCHAR(50) NOT NULL,     -- NOT NULL constraint
    Salary INT
);

INSERT INTO Employees (EmpID, EmpEmail, EmpName, Salary)
VALUES
(1, 'a@company.com', 'Amit', 50000),
(2, 'b@company.com', 'Riya', 60000),
(3, 'c@company.com', 'Karan', 55000),
(4, 'd@company.com', 'Neha', 58000),
(5, 'e@company.com', 'Rahul', 62000),
(6, 'f@company.com', 'Anita', 53000),
(7, 'g@company.com', 'Suresh', 59000),
(8, 'h@company.com', 'Pooja', 61000),
(9, 'i@company.com', 'Vikas', 57000),
(10,'j@company.com', 'Meena', 54000),
(11,'k@company.com', 'Arjun', 65000),
(12,'l@company.com', 'Kavita', 56000);


/*
Question 3 : Explain the difference between LIMIT and OFFSET clauses in SQL. How
would you use them together to retrieve the third page of results, assuming each page
has 10 records?
ANSWER 3:
LIMIT and OFFSET clauses are used in SQL to control the number of rows returned by a query. They are mainly used for pagination, where large result sets are divided into smaller pages.
LIMIT Clause
The LIMIT clause specifies how many records should be returned in the result set.
Use case:
When we want to restrict the output to a fixed number of rows, for example showing only the top 10 records.

OFFSET Clause

The OFFSET clause specifies how many rows should be skipped before starting to return rows.

Use case:
Used when we want to ignore a certain number of initial records.

Using LIMIT and OFFSET Together (Pagination)

When LIMIT and OFFSET are used together, SQL first skips the number of rows specified in OFFSET and then returns the number of rows specified in LIMIT.

*/

-- Fetching the third page of results with 10 records per page
SELECT *
FROM Employees
LIMIT 10 OFFSET 20;

/*
Question 4 : What is a Common Table Expression (CTE) in SQL, and what are its main
benefits? Provide a simple SQL example demonstrating its usage.
A Common Table Expression (CTE) is a temporary named result set defined using the WITH keyword. It exists only for the duration of the query in which it is used and helps break complex SQL queries into simpler, more readable parts. A CTE does not store data permanently in the database.
Main Benefits of CTEs
Improves readability – Complex queries become easier to understand
Reusability within a query – The CTE can be referenced multiple times
Simplifies complex logic – Especially useful for subqueries
Supports recursion – Helpful for hierarchical data (like employee–manager structure)

*/
-- Using a CTE to find employees with salary greater than 55000
WITH HighSalaryEmployees AS (
    SELECT EmpID, EmpName, Salary
    FROM Employees
    WHERE Salary > 55000
)
SELECT *
FROM HighSalaryEmployees;

-- A CTE is a temporary result set defined using the WITH keyword.
-- It improves query readability and structure.
-- CTEs are useful for simplifying complex queries and recursion.

/*
Question 5 : Describe the concept of SQL Normalization and its primary goals. Briefly
explain the first three normal forms (1NF, 2NF, 3NF).
What is SQL Normalization?
SQL Normalization is the process of organizing data in a database to reduce data redundancy and improve data integrity. It involves dividing large tables into smaller, well-structured tables and defining relationships between them using keys. Normalization helps maintain consistent, accurate, and efficient data storage.
Primary Goals of Normalization
Eliminate data redundancy – Avoid storing the same data multiple times
Ensure data consistency – Changes in data occur in one place only
Improve data integrity – Prevent insertion, update, and deletion anomalies
Optimize storage and maintenance – Easier database management
First Normal Form (1NF)
A table is in First Normal Form if:
Each column contains atomic (indivisible) values
There are no repeating groups or multi-valued attributes
Each record can be uniquely identified
Example:
Instead of storing multiple phone numbers in one column, store one phone number per row.
Second Normal Form (2NF)
A table is in Second Normal Form if:
It is already in 1NF
All non-key attributes are fully dependent on the entire primary key
No partial dependency exists
Example:
In a table with a composite primary key, attributes should depend on the full key, not part of it.
Third Normal Form (3NF)
A table is in Third Normal Form if:
It is already in 2NF
There is no transitive dependency
Non-key attributes depend only on the primary key
Example:
Employee table should not store department name if it can be derived from department ID.

*/

-- Unnormalized Table
CREATE TABLE Employee_Unnormalized (
    EmpID INT,
    EmpName VARCHAR(50),
    DeptID INT,
    DeptName VARCHAR(50),
    Skills VARCHAR(100)
);

-- 1NF: Atomic values (remove multi-valued attributes)
CREATE TABLE Employee_1NF (
    EmpID INT,
    EmpName VARCHAR(50),
    DeptID INT,
    DeptName VARCHAR(50),
    Skill VARCHAR(50)
);

-- 2NF: Remove partial dependency
CREATE TABLE Employees_2NF (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT
);

CREATE TABLE Departments_2NF (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

-- 3NF: Remove transitive dependency
CREATE TABLE Employees_3NF (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT
);

CREATE TABLE Departments_3NF (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

/*
Question 6 : Create a database named ECommerceDB and perform the following
tasks:
1. Create the following tables with appropriate data types and constraints:
● Categories
○ CategoryID (INT, PRIMARY KEY)
○ CategoryName (VARCHAR(50), NOT NULL, UNIQUE)
● Products
○ ProductID (INT, PRIMARY KEY)
○ ProductName (VARCHAR(100), NOT NULL, UNIQUE)
○ CategoryID (INT, FOREIGN KEY → Categories)
○ Price (DECIMAL(10,2), NOT NULL)
○ StockQuantity (INT)
● Customers
○ CustomerID (INT, PRIMARY KEY)
○ CustomerName (VARCHAR(100), NOT NULL)
○ Email (VARCHAR(100), UNIQUE)
○ JoinDate (DATE)
● Orders
○ OrderID (INT, PRIMARY KEY)
○ CustomerID (INT, FOREIGN KEY → Customers)
○ OrderDate (DATE, NOT NULL)
○ TotalAmount (DECIMAL(10,2))
*/

-- Step 1: Create Database & Use It
CREATE DATABASE IF NOT EXISTS ECommerceDB;
USE ECommerceDB;

-- Step 2: Create Tables with Constraints
-- Categories Table
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);

-- Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL UNIQUE,
    CategoryID INT,
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE
);

-- Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Step 3: Insert Data
-- Insert into Categories
INSERT INTO Categories (CategoryID, CategoryName) VALUES
(1, 'Electronics'),
(2, 'Books'),
(3, 'Home Goods'),
(4, 'Apparel');

-- Insert into Products
INSERT INTO Products (ProductID, ProductName, CategoryID, Price, StockQuantity) VALUES
(101, 'Laptop Pro', 1, 1200.00, 50),
(102, 'SQL Handbook', 2, 45.50, 200),
(103, 'Smart Speaker', 1, 99.99, 150),
(104, 'Coffee Maker', 3, 75.00, 80),
(105, 'Novel : The Great SQL', 2, 25.00, 120),
(106, 'Wireless Earbuds', 1, 150.00, 100),
(107, 'Blender X', 3, 120.00, 60),
(108, 'T-Shirt Casual', 4, 20.00, 300);

--  Insert into Customers
INSERT INTO Customers (CustomerID, CustomerName, Email, JoinDate) VALUES
(1, 'Alice Wonderland', 'alice@example.com', '2023-01-10'),
(2, 'Bob the Builder', 'bob@example.com', '2022-11-25'),
(3, 'Charlie Chaplin', 'charlie@example.com', '2023-03-01'),
(4, 'Diana Prince', 'diana@example.com', '2021-04-26');

-- Insert into Orders
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(1001, 1, '2023-04-26', 1245.50),
(1002, 2, '2023-10-12', 99.99),
(1003, 1, '2023-07-01', 145.00),
(1004, 3, '2023-01-14', 150.00),
(1005, 2, '2023-09-24', 120.00),
(1006, 1, '2023-06-19', 20.00);

-- ✅ FINAL CHECK
SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Customers;
SELECT * FROM Orders;

/* Question 7 : Generate a report showing CustomerName, Email, and the
TotalNumberofOrders for each customer. Include customers who have not placed
any orders, in which case their TotalNumberofOrders should be 0. Order the results
by CustomerName.*/

SELECT 
    c.CustomerName,
    c.Email,
    COUNT(o.OrderID) AS TotalNumberOfOrders
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY 
    c.CustomerID, c.CustomerName, c.Email
ORDER BY 
    c.CustomerName;
    
/*
Question 8 : Retrieve Product Information with Category: Write a SQL query to
display the ProductName, Price, StockQuantity, and CategoryName for all
products. Order the results by CategoryName and then ProductName alphabetically.
*/
SELECT
    p.ProductName,
    p.Price,
    p.StockQuantity,
    c.CategoryName
FROM Products p
JOIN Categories c
    ON p.CategoryID = c.CategoryID
ORDER BY
    c.CategoryName ASC,
    p.ProductName ASC;

/*
Question 9 : Write a SQL query that uses a Common Table Expression (CTE) and a
Window Function (specifically ROW_NUMBER() or RANK()) to display the
CategoryName, ProductName, and Price for the top 2 most expensive products in
each CategoryName
*/
WITH RankedProducts AS (
    SELECT
        c.CategoryName,
        p.ProductName,
        p.Price,
        ROW_NUMBER() OVER (
            PARTITION BY c.CategoryName
            ORDER BY p.Price DESC
        ) AS rn
    FROM Products p
    JOIN Categories c
        ON p.CategoryID = c.CategoryID
)
SELECT
    CategoryName,
    ProductName,
    Price
FROM RankedProducts
WHERE rn <= 2
ORDER BY CategoryName, Price DESC;

/*
Question 10 : You are hired as a data analyst by Sakila Video Rentals, a global movie
rental company. The management team is looking to improve decision-making by
analyzing existing customer, rental, and inventory data.
Using the Sakila database, answer the following business questions to support key strategic
initiatives.
Tasks & Questions:
1. Identify the top 5 customers based on the total amount they’ve spent. Include customer
name, email, and total amount spent.
2. Which 3 movie categories have the highest rental counts? Display the category name
and number of times movies from that category were rented.
3. Calculate how many films are available at each store and how many of those have
never been rented.
4. Show the total revenue per month for the year 2023 to analyze business seasonality.
5. Identify customers who have rented more than 10 times in the last 6 months.
*/

-- Top 5 Customers by Total Amount Spent
SELECT 
    c.CustomerName AS customer_name,
    c.Email AS email,
    SUM(o.TotalAmount) AS total_amount_spent
FROM customers c
JOIN orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName, c.Email
ORDER BY total_amount_spent DESC
LIMIT 5;

-- 2️⃣ Total Revenue per Month for 2023
SELECT 
    DATE_FORMAT(o.OrderDate, '%Y-%m') AS month,
    SUM(o.TotalAmount) AS total_revenue
FROM orders o
WHERE YEAR(o.OrderDate) = 2023
GROUP BY DATE_FORMAT(o.OrderDate, '%Y-%m')
ORDER BY month;

SELECT 
    c.CustomerName AS customer_name,
    c.Email AS email,
    COUNT(o.OrderID) AS order_count
FROM customers c
JOIN orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderDate >= CURRENT_DATE - INTERVAL 6 MONTH
GROUP BY c.CustomerID, c.CustomerName, c.Email
HAVING COUNT(o.OrderID) > 10
ORDER BY order_count DESC;

SELECT 
    c.CategoryName AS category_name,
    COUNT(p.ProductID) AS total_products
FROM products p
JOIN categories c ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryID, c.CategoryName
ORDER BY total_products DESC;

