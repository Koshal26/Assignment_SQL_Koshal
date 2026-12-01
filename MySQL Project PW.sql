-- USE PW;
-- Q1. Create a table called employees with the following structure?
-- : emp_id (integer, should not be NULL and should be a primary key)
-- : emp_name (text, should not be NULL)Q
-- : age (integer, should have a check constraint to ensure the age is at least 18)Q
-- : email (text, should be unique for each employee)Q
-- : salary (decimal, with a default value of 30,000).
-- Write the SQL query to create the above table with all constraints.
-- ANS-1
CREATE TABLE employees (
emp_id INT PRIMARY KEY NOT NULL,
emp_name TEXT NOT NULL,
age INT CHECK(age >= 18),
email VARCHAR(20) UNIQUE,
SALARY DECIMAL DEFAULT(30000)
);


-- Q2. Explain the purpose of constraints and how they help maintain data integrity in a database. Provide 
-- examples of common types of constraints.

-- ANS-2 
-- Database constraints are rules applied to columns or tables to restrict the type of data that can enter the database.

-- Purpose & Data Integrity
-- Constraints act as automated gatekeepers. They protect data integrity by ensuring that:
-- Validity: Only accurate and formatted data is stored (preventing illogical entries like negative ages).
-- Consistency & Accuracy: Duplicate records or missing mandatory fields are blocked.
-- Referential Integrity: Relationships between tables remain intact (preventing orphaned records, like an order assigned to a non-existent customer).

-- Common Types of Constraints
-- PRIMARY KEY
-- Uniquely identifies each record in a table. It cannot contain NULL values and must be unique.
-- Example: employee_id INT PRIMARY KEY
-- FOREIGN KEY
-- Links two tables together, ensuring that a value in one table matches a valid record in another to maintain referential integrity.
-- Example: branch_id INT REFERENCES branches(branch_id)
-- NOT NULL
-- Ensures that a column cannot accept a missing or empty value.
-- Example: employee_name VARCHAR(100) NOT NULL
-- UNIQUE
-- Guarantees that all values in a column are distinct from one another.
-- Example: email VARCHAR(150) UNIQUE


-- Q.3 .Why would you apply the NOT NULL constraint to a column? Can a primary key contain NULL values? Justify your answer.

-- ANS-3 
-- Why Apply the NOT NULL Constraint-
-- You apply the NOT NULL constraint to ensure that a column cannot accept missing or empty values. 
-- This is used for critical data fields where a record is incomplete or invalid without it—such as an employee's name,
--  a transaction date, or a product price.
-- Applying NOT NULL prevents:
-- Incomplete data entry that could break business logic.
-- Calculation errors or unexpected behavior in queries 
-- (since aggregate functions like SUM() or AVG() handle NULL values differently depending on the function).

-- Can a Primary Key Contain NULL Values-
-- No, a primary key cannot contain NULL values.
-- Justification:
-- Uniquely Identifies Rows: The fundamental role of a primary key is to act as a unique identifier for every single record in a table. 
-- If a column allowed NULL, you would have rows with "unknown" or missing identifiers.
-- Uniqueness Violation: In SQL, NULL represents an unknown or missing value and is not considered equal to any other value 
-- (not even another NULL). If NULL were allowed in a primary key, 
-- a table could technically contain multiple rows with NULL, instantly violating the core rule that a primary key must be unique.
-- By definition, a primary key is a combination of a NOT NULL constraint and a UNIQUE constraint.


-- Q.4 Explain the steps and SQL commands used to add or remove constraints on an existing table. Provide an
-- example for both adding and removing a constraint.

-- ANS-4 
-- To modify constraints on an existing table in MySQL, you use the ALTER TABLE statement. 
-- This allows you to update the table structure without needing to drop and recreate it.
-- 1. Adding a Constraint to an Existing Table
-- To add a constraint, you use the ALTER TABLE command combined with the ADD clause. 
-- Giving the constraint an explicit name makes it much easier to reference or drop later.
-- General Syntax:
ALTER TABLE employees
ADD CONSTRAINT chk_salary CHECK (SALARY >= 0);

-- Removing a Constraint from an Existing Table
-- To remove a constraint, you use ALTER TABLE combined with a drop command. 
-- The exact syntax depends on the type of constraint (e.g., DROP CHECK, DROP FOREIGN KEY, or DROP INDEX for unique keys).
-- General Syntax:
-- For Check Constraints
ALTER TABLE table_name 
DROP CHECK constraint_name;

-- For Foreign Keys
ALTER TABLE table_name 
DROP FOREIGN KEY constraint_name;

-- For Unique or Primary Keys (which are backed by indexes)
ALTER TABLE table_name 
DROP INDEX index_name;

-- Example:
-- To remove the chk_salary check constraint
ALTER TABLE employees
DROP CHECK chk_salary;
-- For NOT NULL constraints, you modify the column definition instead of dropping a named constraint, using: 
-- ALTER TABLE employees MODIFY column_name datatype NULL;


-- Q.5  Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints.
-- Provide an example of an error message that might occur when violating a constraint.

-- ANS-5 
-- When you attempt to insert, update, or delete data in a way that violates a defined constraint,
-- the database management system (DBMS) immediately rejects the operation, halts execution of the query,
-- and rolls back any partial changes to prevent the database from entering an invalid state.

-- Consequences by Operation Type
-- Insert Violations: If new data breaks a rule (such as inserting a duplicate value into a UNIQUE column,
-- a NULL into a NOT NULL column, or an invalid value into a CHECK constraint), the row is refused, and no record is added.

-- Update Violations: If an update changes existing data to a value that violates a constraint 
-- (like setting an age to a negative number or changing a foreign key to a non-existent ID), 
-- the modification is blocked, and the existing data remains unchanged.

-- Delete Violations: This typically happens with Foreign Key constraints.
-- If you try to delete a parent record (e.g., a department) while child records still reference it 
-- (e.g., employees assigned to that department), the deletion is blocked to prevent "orphaned" records, 
-- unless a CASCADE rule was explicitly configured.

-- Example Error Message
-- When a constraint violation occurs, 
-- MySQL returns a specific error code along with a descriptive message explaining why the operation failed.
-- Example 1: Violating a UNIQUE constraint
-- If you try to insert a duplicate email into a column marked as UNIQUE:
-- "ERROR 1062 (23000): Duplicate entry 'user@example.com' for key 'users.email'"


-- Q.6 You created a products table without constraints as follows:

CREATE TABLE products (
    product_id INT,
    product_name VARCHAR(50),
    price DECIMAL(10, 2));
-- Now, you realise that?
-- : The product_id should be a primary key.
-- : The price should have a default value of 50.00

-- ANS-6
ALTER TABLE products MODIFY COLUMN product_id INT primary key;
ALTER TABLE products MODIFY COLUMN price DECIMAL(10,2) DEFAULT(50);


-- Q.7 You have 2 Tables, Write a query to fetch the student_name and class_name for each student using an INNER JOIN.
-- ANS-7
CREATE TABLE students (
student_id INT NOT NULL,
student_name VARCHAR(20),
class_id INT NOT NULL);

CREATE TABLE classes(
class_id INT NOT NULL,
class_name VARCHAR(20));

INSERT INTO students VALUES (1, "Alice", 101), (2, "Bob", 102), (3, "Charlie", 101);
INSERT INTO classes VALUES (101, "Math"), (102, "Science"), (103, "History");

-- Inner Join Query -
SELECT students.student_name, classes.class_name FROM students 
INNER JOIN classes
ON students.class_id = classes.class_id;


-- Q.8 Write a query that shows all order_id, customer_name, and product_name, ensuring that all products are
-- listed even if they are not associated with an order
-- Hint: (use INNER JOIN and LEFT JOIN).

-- ANS-8 

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT,
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) 
        REFERENCES Customers(customer_id)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    order_id INT,
    CONSTRAINT fk_order FOREIGN KEY (order_id) 
        REFERENCES Orders(order_id)
);

INSERT INTO Customers (customer_id, customer_name) VALUES
(101, 'Alice'),
(102, 'Bob');

INSERT INTO Orders (order_id, order_date, customer_id) VALUES
(1, '2024-01-01', 101),
(2, '2024-01-03', 102);

INSERT INTO Products (product_id, product_name, order_id) VALUES
(1, 'Laptop', 1),
(2, 'Phone', NULL);

-- Join Query
SELECT o.order_id, c.customer_name, p.product_name
FROM Products p
LEFT JOIN Orders o ON p.order_id = o.order_id
LEFT JOIN Customers c ON o.customer_id = c.customer_id;


-- Q.9 Write a query to find the total sales amount for each product using an INNER JOIN and the SUM() function.

-- ANS-9 - 
CREATE TABLE Products_9 (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL
);

CREATE TABLE Sales_9 (
    sale_id INT PRIMARY KEY,
    product_id INT,
    amount DECIMAL(10, 2),
    CONSTRAINT fk_product FOREIGN KEY (product_id) 
        REFERENCES Products_9(product_id)
);

INSERT INTO Products_9 (product_id, product_name) VALUES
(101, 'Laptop'),
(102, 'Phone');

INSERT INTO Sales_9 (sale_id, product_id, amount) VALUES
(1, 101, 500),
(2, 102, 300),
(3, 101, 700);

-- Join Query - 
SELECT P.product_name, SUM(S.amount) AS "Total_Sales" FROM Sales_9 S 
JOIN Products_9 P ON S.product_id = P.product_id GROUP BY P.product_name;


-- Q.10 Write a query to display the order_id, customer_name, and the quantity of products ordered by each
-- customer using an INNER JOIN between all three tables.

-- ANS-10 - 
CREATE TABLE Customers_10 (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE Orders_10 (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT,
    CONSTRAINT fk_customer_9 FOREIGN KEY (customer_id) 
        REFERENCES Customers_9(customer_id)
);

CREATE TABLE Order_Details_10 (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT fk_order_9 FOREIGN KEY (order_id) 
        REFERENCES Orders_9(order_id)
);

INSERT INTO Customers_10 (customer_id, customer_name) VALUES
(1, 'Alice'),
(2, 'Bob');

INSERT INTO Orders_9 (order_id, order_date, customer_id) VALUES
(1, '2024-01-02', 1),
(2, '2024-01-05', 2);

INSERT INTO Order_Details_10 (order_id, product_id, quantity) VALUES
(1, 101, 2),
(1, 102, 1),
(2, 101, 3);

-- JOIN Query
SELECT o.order_id, c.customer_name, od.quantity
FROM Orders_10 o
INNER JOIN Customers_10 c ON o.customer_id = c.customer_id
INNER JOIN Order_Details_10 od ON o.order_id = od.order_id;


-------- SQL COMMANDS SECTION --------

USE Mavenmovies;
-- Q.1 Identify the primary keys and foreign keys in maven movies db. Discuss the differences.

-- ANS-1 Query to view all Foreign Keys in the Maven Movies DB
SELECT 
    TABLE_NAME,
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM 
    INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE 
    TABLE_SCHEMA = 'mavenmovies' 
    AND REFERENCED_TABLE_NAME IS NOT NULL;

SELECT 
    TABLE_NAME,
    CONSTRAINT_NAME,
    COLUMN_NAME
FROM 
    INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE 
    TABLE_SCHEMA = 'mavenmovies' 
    AND CONSTRAINT_NAME = 'PRIMARY';
    
-- Primary Key (PK):
-- Purpose: Uniquely identifies each row or record within a table.
-- Uniqueness: Must be strictly unique; duplicate values are not allowed.
-- Nullability: Cannot contain NULL values (NOT NULL is strictly enforced).
-- Quantity: A table can have only one primary key (which can be a single column or a composite of multiple columns).

-- Foreign Key (FK):
-- Purpose: Links records in a child table to the primary key of a parent table to establish relationships.
-- Uniqueness: Allows duplicate values since multiple child records can point to the same parent record.
-- Nullability: Can often contain NULL values to represent optional associations.
-- Quantity: A table can have multiple foreign keys connecting to various other parent tables.


-- Q.2 List all details of actors

-- Ans-2
SELECT 
    a.*, 
    fa.film_id,
    f.*,
    fc.category_id,
    ft.*,
    aa.*
FROM 
    actor a
LEFT JOIN 
    film_actor fa ON a.actor_id = fa.actor_id
LEFT JOIN 
    film f ON fa.film_id = f.film_id
LEFT JOIN 
    film_category fc ON f.film_id = fc.film_id
LEFT JOIN 
    film_text ft ON f.film_id = ft.film_id
LEFT JOIN 
    actor_award aa ON a.actor_id = aa.actor_id;
    

-- Q.3 List all customer information from DB.

-- ANS-3
SELECT 
    c.customer_id,
    c.first_name AS customer_first_name,
    c.last_name AS customer_last_name,
    c.email,
    c.create_date,
    -- Store info
    s.store_id,
    -- Address info
    a.address,
    a.district,
    a.postal_code,
    -- City & Country
    ci.city,
    co.country,
    -- Rental info
    r.rental_id,
    r.rental_date,
    r.return_date,
    -- Film info
    f.title AS film_title,
    f.release_year,
    -- Payment info
    p.payment_id,
    p.amount,
    p.payment_date
FROM 
    customer c
LEFT JOIN 
    store s ON c.store_id = s.store_id
LEFT JOIN 
    address a ON c.address_id = a.address_id
LEFT JOIN 
    city ci ON a.city_id = ci.city_id
LEFT JOIN 
    country co ON ci.country_id = co.country_id
LEFT JOIN 
    rental r ON c.customer_id = r.customer_id
LEFT JOIN 
    inventory i ON r.inventory_id = i.inventory_id
LEFT JOIN 
    film f ON i.film_id = f.film_id
LEFT JOIN 
    payment p ON c.customer_id = p.customer_id;
    
    
-- Q.4 List different countries.

-- ANS-4
SELECT DISTINCT country FROM country;


-- Q.5 Display all active customers.

-- ANS-5
SELECT * 
FROM customer 
WHERE active = 1;


-- Q.6 List of all rental IDs for customer with ID 1.

-- ANS-6 
SELECT rental_id 
FROM rental 
WHERE customer_id = 1;


-- Q.7 Display all the films whose rental duration is greater than 5

-- ANS-7
SELECT * 
FROM film 
WHERE rental_duration > 5;


-- Q.8 List the total number of films whose replacement cost is greater than $15 and less than $20

-- ANS-8
SELECT COUNT(*) AS total_films 
FROM film 
WHERE replacement_cost > 15 AND replacement_cost < 20;


-- Q.9 Display the count of unique first names of actors.

-- ANS-9 
SELECT COUNT(DISTINCT first_name) AS unique_first_names_count 
FROM actor;


-- Q.10 Display the first 10 records from the customer table

-- ANS-10 
SELECT * 
FROM customer 
LIMIT 10;


-- Q.11 Display the first 3 records from the customer table whose first name starts with ‘b’

-- ANS-11
SELECT * 
FROM customer 
WHERE first_name LIKE 'b%' 
LIMIT 3;


-- Q.12 Display the names of the first 5 movies which are rated as ‘G

-- ANS-12
SELECT title 
FROM film 
WHERE rating = 'G' 
LIMIT 5;


-- Q.13 Find all customers whose first name starts with "a"

-- ANS-13
SELECT * 
FROM customer 
WHERE first_name LIKE 'a%';


-- Q.14 Find all customers whose first name ends with "a"

-- ANS-14
SELECT * 
FROM customer 
WHERE first_name LIKE '%a';


-- Q.15 Display the list of first 4 cities which start and end with ‘a’ 

-- ANS-15
SELECT city 
FROM city 
WHERE city LIKE 'a%a' 
LIMIT 4;


-- Q.16 Find all customers whose first name have "NI" in any position

-- ANS-16
SELECT * 
FROM customer 
WHERE first_name LIKE '%NI%';


-- Q.17  Find all customers whose first name have "r" in the second position

-- ANS-17
SELECT * 
FROM customer 
WHERE first_name LIKE '_r%';


-- Q.18 Find all customers whose first name starts with "a" and are at least 5 characters in length

-- ANS-18
SELECT * 
FROM customer 
WHERE first_name LIKE 'a____%';


-- Q.19 Find all customers whose first name starts with "a" and ends with "o"

-- ANS-19
SELECT * 
FROM customer 
WHERE first_name LIKE 'a%o';


-- Q.20 Get the films with pg and pg-13 rating using IN operator

-- ANS-20
SELECT * 
FROM film 
WHERE rating IN ('PG', 'PG-13');


-- Q.21 Get the films with length between 50 to 100 using between operator.

-- ANS-21
SELECT * 
FROM film 
WHERE length BETWEEN 50 AND 100;


-- Q.22 Get the top 50 actors using limit operator

-- ANS-22
SELECT * 
FROM actor 
LIMIT 50;


-- Q.23 Get the distinct film ids from inventory table

-- ANS-23
SELECT DISTINCT film_id 
FROM inventory;


-------- FUNCTIONS --------
----- Basic Aggregate Functions: -----

-- Question 1: Retrieve the total number of rentals made in the Sakila database.

-- ANS-1 
SELECT COUNT(*) AS total_rentals 
FROM rental;

-- Question 2: Find the average rental duration (in days) of movies rented from the Sakila database.

-- ANS-2
SELECT AVG(rental_duration) AS avg_rental_duration_days
FROM film;

-- Question 3: Display the first name and last name of customers in uppercase.

-- ANS-3
SELECT UPPER(first_name) AS first_name, 
       UPPER(last_name) AS last_name 
FROM customer;

-- Question 4: Extract the month from the rental date and display it alongside the rental ID.

-- ANS-4
SELECT rental_id, 
       MONTH(rental_date) AS rental_month 
FROM rental;

-- Question 5: Retrieve the count of rentals for each customer (display customer ID and the count of rentals).

-- ANS-5
SELECT customer_id, 
       COUNT(rental_id) AS rental_count 
FROM rental 
GROUP BY customer_id;

-- Question 6: Find the total revenue generated by each store.

-- ANS-6
SELECT s.store_id, 
       SUM(p.amount) AS total_revenue 
FROM store s
JOIN staff st ON s.store_id = st.store_id
JOIN payment p ON st.staff_id = p.staff_id
GROUP BY s.store_id;

-- Question 7:
-- Determine the total number of rentals for each category of movies.
-- Hint: JOIN film_category, film, and rental tables, then use cOUNT () and GROUP BY.

-- ANS-7 
SELECT c.name AS category_name, 
       COUNT(r.rental_id) AS total_rentals
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name;

-- Question 8:Find the average rental rate of movies in each language.
-- Hint: JOIN film and language tables, then use AVG () and GROUP BY.

-- ANS-8
SELECT l.name AS language, 
       AVG(f.rental_rate) AS avg_rental_rate
FROM film f
JOIN language l ON f.language_id = l.language_id
GROUP BY l.name;

-- Questions 9 - Display the title of the movie, customer s first name, and last name who rented it.
-- Hint: Use JOIN between the film, inventory, rental, and customer tables.

-- ANS-9
SELECT f.title, 
       c.first_name, 
       c.last_name
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN customer c ON r.customer_id = c.customer_id;

-- Question 10: Retrieve the names of all actors who have appeared in the film "Gone with the Wind."
-- Hint: Use JOIN between the film actor, film, and actor tables.

-- ANS-10
SELECT a.first_name, 
       a.last_name 
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'GONE WITH THE WIND';
-- (No movie name like this exists)

-- Question 11: Retrieve the customer names along with the total amount they've spent on rentals.
-- Hint: JOIN customer, payment, and rental tables, then use SUM() and GROUP BY.

-- ANS-11
SELECT c.first_name, 
       c.last_name, 
       SUM(p.amount) AS total_spent
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Question 12: List the titles of movies rented by each customer in a particular city (e.g., 'London').
-- Hint: JOIN customer, address, city, rental, inventory, and film tables, then use GROUP BY.

SELECT ci.city, 
       c.first_name, 
       c.last_name, 
       GROUP_CONCAT(DISTINCT f.title ORDER BY f.title SEPARATOR ', ') AS rented_movies
FROM customer c
JOIN address a ON c.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
GROUP BY ci.city_id, ci.city, c.customer_id, c.first_name, c.last_name;

-- Question 13: Display the top 5 rented movies along with the number of times they've been rented.
-- Hint: JOIN film, inventory, and rental tables, then use COUNT () and GROUP BY, and limit the results.

-- ANS-13
SELECT f.title, 
       COUNT(r.rental_id) AS rental_count
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
ORDER BY rental_count DESC
LIMIT 5;

-- Question 14: Determine the customers who have rented movies from both stores (store ID 1 and store ID 2).
-- Hint: Use JOINS with rental, inventory, and customer tables and consider COUNT() and GROUP BY.

-- ANS-14
SELECT c.customer_id, 
       c.first_name, 
       c.last_name
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
JOIN inventory i ON r.inventory_id = i.inventory_id
WHERE i.store_id IN (1, 2)
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT i.store_id) = 2;

----- WINDOWS FUNCTION: -----
-- Q.1. Rank the customers based on the total amount they've spent on rentals.

-- ANS-1
SELECT c.customer_id,
       c.first_name,
       c.last_name,
       SUM(p.amount) AS total_spent,
       RANK() OVER (ORDER BY SUM(p.amount) DESC) AS customer_rank
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

-- Q.2 Calculate the cumulative revenue generated by each film over time.

-- ANS-2
SELECT f.film_id,
       f.title,
       p.payment_date,
       p.amount,
       SUM(p.amount) OVER (partition by f.film_id ORDER BY p.payment_date) AS Cumulative
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN payment p ON r.rental_id = p.rental_id;

-- Q.3. Determine the average rental duration for each film, considering films with similar lengths.

-- ANS-3
SELECT film_id,
       title,
       length,
       rental_duration,
       ROUND(AVG(rental_duration) OVER (PARTITION BY length),2) AS avg_duration_for_length
FROM film
ORDER BY length, title;

-- Q.4. Identify the top 3 films in each category based on their rental counts

-- ANS-4
SELECT category_name,
       film_title,
       total_rentals,
       film_rank
FROM (SELECT c.name AS category_name,
           f.title AS film_title,
           COUNT(r.rental_id) AS total_rentals,
           DENSE_RANK() OVER (
               PARTITION BY c.category_id 
               ORDER BY COUNT(r.rental_id) DESC
           ) AS film_rank
    FROM category c
    JOIN film_category fc ON c.category_id = fc.category_id
    JOIN film f ON fc.film_id = f.film_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.category_id, c.name, f.film_id, f.title)
    AS ranked_films
WHERE film_rank <= 3
ORDER BY category_name, film_rank, total_rentals DESC;

-- Q.5. Calculate the difference in rental counts between each customer's total rentals and the average rentals
-- across all customers

-- ANS-5
SELECT customer_id, (AVG(COUNT(rental_id)) - 
(SELECT customer_id, COUNT(rental_id) AS Total_Rental FROM rental 
GROUP BY customer_id)) AS PP FROM rental GROUP BY customer_id;

WITH customer_totals AS (
    SELECT customer_id,
           COUNT(rental_id) AS total_rentals
    FROM rental
    GROUP BY customer_id
)
SELECT customer_id,
       total_rentals,
       AVG(total_rentals) OVER() AS overall_avg,
       total_rentals - AVG(total_rentals) OVER() AS difference_from_avg
FROM customer_totals;

-- Q.6. Find the monthly revenue trend for the entire rental store over time.
-- ANS-6
SELECT DATE_FORMAT(payment_date, '%Y-%m') AS revenue_month,
       SUM(amount) AS monthly_revenue
FROM payment
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
ORDER BY revenue_month;

-- Q.7. Identify the customers whose total spending on rentals falls within the top 20% of all customers

-- ANS-7
WITH Top_20 AS (SELECT customer_id,
           SUM(amount) AS total_amount,
           NTILE(5) OVER (ORDER BY SUM(amount) DESC) AS percentile_bucket
    FROM payment
    GROUP BY customer_id)
    SELECT customer_id, total_amount FROM Top_20
    WHERE percentile_bucket = 1;
    
-- Q.8. Calculate the running total of rentals per category, ordered by rental count.
-- ANS-8 
WITH category_rentals AS (
    SELECT c.category_id,
           c.name AS category_name,
           COUNT(r.rental_id) AS rental_count
    FROM category c
    JOIN film_category fc ON c.category_id = fc.category_id
    JOIN film f ON fc.film_id = f.film_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.category_id, c.name
)
SELECT category_name,
       rental_count,
       SUM(rental_count) OVER (ORDER BY rental_count ASC) AS running_total_rentals
FROM category_rentals
ORDER BY rental_count ASC;

-- Q.9. Find the films that have been rented less than the average rental count for their respective categories.

-- ANS-9
WITH Rentt AS (SELECT c.category_id,
           c.name AS category_name, f.title as title,
           COUNT(r.rental_id) AS rental_count
    FROM category c
    JOIN film_category fc ON c.category_id = fc.category_id
    JOIN film f ON fc.film_id = f.film_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    GROUP BY c.category_id, category_name, title
    ),
    Average AS (SELECT category_name, title, rental_count,
           AVG(rental_count) OVER (PARTITION BY category_id) AS rental_avg
	FROM Rentt)
    
    SELECT category_name, title, rental_count, rental_avg FROM Average
    WHERE rental_count < rental_avg ORDER BY category_name, rental_count ASC, title ASC;
    
-- Q.10. Identify the top 5 months with the highest revenue and display the revenue generated in each month
    
-- ANS-10
SELECT DATE_FORMAT(payment_date, '%Y-%m') AS Months, ROUND(SUM(amount),0) AS Total_sale FROM
rental r JOIN payment p ON
r.rental_id = p.rental_id GROUP BY Months ORDER BY Total_sale DESC LIMIT 5;


-------- Normalisation & CTE --------


-- Q.1. First Normal Form (1NF):
-- a. Identify a table in the Sakila database that violates 1NF. Explain how you would normalize it to achieve 1NF.

-- ANS.1
-- First Normal Form (1NF) requires that every column hold atomic (indivisible) values—meaning a single cell 
-- should represent a single fact/value, rather than a list or set of multiple values bundled together.
-- In Sakila's schema, special_features is defined as a MySQL SET data type
ALTER TABLE film
DROP COLUMN special_features;

CREATE TABLE special_feature (
    special_feature_id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE film_special_feature (
    film_id SMALLINT UNSIGNED NOT NULL,
    special_feature_id TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (film_id, special_feature_id),
    CONSTRAINT fk_fsf_film FOREIGN KEY (film_id) REFERENCES film (film_id),
    CONSTRAINT fk_fsf_feature FOREIGN KEY (special_feature_id) REFERENCES special_feature (special_feature_id)
);

-- Q.2 Second normal Form (2NF):
 -- a. Choose a table in Sakila and describe how you would determine whether it is in 2NF. 
 -- If it violates 2NF, explain the steps to normalize it.
 
 -- ANS-2
-- Choosing a Table: film_actor
-- Table - "film_actor" Composite primary key: (actor_id, film_id)   
-- Non-key column: last_update (records when that specific actor–film assignment row was created or last updated)   
-- Verdict: film_actor already satisfies 2NF because last_update describes the relationship
-- between that specific actor and that specific film, not actor_id alone or film_id alone.

-- Suppose someone modified film_actor and added actor_name and film_title directly onto film_actor:
-- actor_name depends only on actor_id (part of the composite key), not on (actor_id, film_id).
-- film_title depends only on film_id (the other part of the composite key), not on (actor_id, film_id).
-- That creates partial dependencies, causing repeated text across 
-- every row where an actor or film appears and making updates error-prone.
-- Steps to Normalize a 2NF Violation
-- Identify partially dependent columns: List every non-key column that relies
--  on only a subset of the composite primary key rather than the full key.
-- Move those columns to the table where their true key lives: Put actor_name on the
--  actor table (keyed by actor_id) and film_title on the film table (keyed by film_id).
-- Keep only full-key attributes in the junction table: Leave actor_id, film_id, 
-- and attributes belonging strictly to the pair (like last_update) in film_actor, 
-- joining actor and film in queries when you need names or titles.

-- Example: removing partially dependent columns from a modified film_actor table
ALTER TABLE film_actor
DROP COLUMN actor_name,
DROP COLUMN film_title;

-- Q.3. Third Normal Form (3NF):
-- Identify a table in Sakila that violates 3NF. Describe the transitive dependencies 
-- present and outline the steps to normalize the table to 3NF.

-- ANS-3
-- In the standard Sakila schema, location data is already split across address, city,
--  and country specifically to avoid this exact 3NF violation. So to answer this question directly, 
--  we look at a denormalized / flattened version of customer 
-- (or a customer-address table) where city and country are placed directly inside customer.

----- Example Table Violating 3NF: A Flattened customer Table
-- Suppose customer has primary key customer_id and stores location details directly on the row:
-- customer(customer_id, first_name, last_name, address, postal_code, city, country)
-- Primary Key: customer_id
-- Non-key attributes: first_name, last_name, address, postal_code, city, country

 ----- Steps to Normalize the Table to 3NF
 CREATE TABLE country (
    country_id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    country VARCHAR(50) NOT NULL
);

CREATE TABLE city (
    city_id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(50) NOT NULL,
    country_id SMALLINT UNSIGNED NOT NULL,
    CONSTRAINT fk_city_country FOREIGN KEY (country_id) REFERENCES country (country_id)
);

CREATE TABLE address (
    address_id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    address VARCHAR(50) NOT NULL,
    postal_code VARCHAR(10),
    city_id SMALLINT UNSIGNED NOT NULL,
    CONSTRAINT fk_address_city FOREIGN KEY (city_id) REFERENCES city (city_id)
);

-- Customer links to address_id rather than storing city and country directly
ALTER TABLE customer
DROP COLUMN address,
DROP COLUMN postal_code,
DROP COLUMN city,
DROP COLUMN country,
ADD COLUMN address_id SMALLINT UNSIGNED NOT NULL,
ADD CONSTRAINT fk_customer_address FOREIGN KEY (address_id) REFERENCES address (address_id);

-- Q.4 Normalization Process:
-- Take a specific table in Sakila and guide through the process of normalizing it from the initial 
-- unnormalized form up to at least 2NF

-- ANS-4
DROP DATABASE IF EXISTS sakila_2nf_practice;
CREATE DATABASE sakila_2nf_practice;
USE sakila_2nf_practice;

-- ----------------------------------------------------------------------------
-- STAGE 0: UNNORMALIZED FORM (UNF)
-- Problem: 'rented_items' packs multiple values/items into one cell, and
-- customer/staff names are repeated alongside rental details.
-- ----------------------------------------------------------------------------
CREATE TABLE rental_unf (
    rental_id INT UNSIGNED,
    rental_date DATETIME,
    customer_id SMALLINT UNSIGNED,
    customer_name VARCHAR(100),
    staff_id TINYINT UNSIGNED,
    staff_name VARCHAR(100),
    rented_items TEXT
);

INSERT INTO rental_unf VALUES
(101, '2026-05-01 10:00:00', 12, 'Riya Sharma', 1, 'Mike Hillyer', 'ACADEMY DINOSAUR (#5, returned 2026-05-03), ACE GOLDFINGER (#18, returned 2026-05-04)'),
(102, '2026-05-02 14:30:00', 12, 'Riya Sharma', 2, 'Jon Stephens', 'ADAPTATION HOLES (#42, returned 2026-05-05)');

SELECT * FROM rental_unf;

-- ----------------------------------------------------------------------------
-- STAGE 1: FIRST NORMAL FORM (1NF)
-- Rule: Atomic values in every cell, no repeating groups/bundles, and a
-- unique primary key for every row -> composite key (rental_id, inventory_id).
-- Note: Still has partial dependencies (e.g., rental_date depends only on
-- rental_id; film_title depends on the film, not the rental pair).
-- ----------------------------------------------------------------------------
CREATE TABLE rental_1nf (
    rental_id INT UNSIGNED NOT NULL,
    inventory_id MEDIUMINT UNSIGNED NOT NULL,
    rental_date DATETIME NOT NULL,
    return_date DATETIME NULL,
    customer_id SMALLINT UNSIGNED NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    staff_id TINYINT UNSIGNED NOT NULL,
    staff_name VARCHAR(100) NOT NULL,
    film_title VARCHAR(128) NOT NULL,
    PRIMARY KEY (rental_id, inventory_id)
);

INSERT INTO rental_1nf VALUES
(101, 5,  '2026-05-01 10:00:00', '2026-05-03 18:00:00', 12, 'Riya Sharma', 1, 'Mike Hillyer', 'ACADEMY DINOSAUR'),
(101, 18, '2026-05-01 10:00:00', '2026-05-04 12:00:00', 12, 'Riya Sharma', 1, 'Mike Hillyer', 'ACE GOLDFINGER'),
(102, 42, '2026-05-02 14:30:00', '2026-05-05 16:00:00', 12, 'Riya Sharma', 2, 'Jon Stephens', 'ADAPTATION HOLES');

SELECT * FROM rental_1nf;

-- ----------------------------------------------------------------------------
-- STAGE 2: SECOND NORMAL FORM (2NF)
-- Rule: Must be in 1NF, and every non-key column must depend on the FULL
-- primary key—not just part of a composite key.
-- Fix:
--   1. 'rentals' (PK: rental_id) holds rental-level attributes.
--   2. 'rental_items' (PK: rental_id, inventory_id) holds item-level
--      attributes for that rental (such as return_date).
--   3. 'customer', 'staff', and 'film' hold entity-specific details.
-- ----------------------------------------------------------------------------
CREATE TABLE customer (
    customer_id SMALLINT UNSIGNED PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

CREATE TABLE staff (
    staff_id TINYINT UNSIGNED PRIMARY KEY,
    staff_name VARCHAR(100) NOT NULL
);

CREATE TABLE film (
    film_id SMALLINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    film_title VARCHAR(128) NOT NULL UNIQUE
);

CREATE TABLE rentals (
    rental_id INT UNSIGNED PRIMARY KEY,
    rental_date DATETIME NOT NULL,
    customer_id SMALLINT UNSIGNED NOT NULL,
    staff_id TINYINT UNSIGNED NOT NULL,
    CONSTRAINT fk_rentals_customer FOREIGN KEY (customer_id) REFERENCES customer (customer_id),
    CONSTRAINT fk_rentals_staff FOREIGN KEY (staff_id) REFERENCES staff (staff_id)
);

CREATE TABLE rental_items (
    rental_id INT UNSIGNED NOT NULL,
    inventory_id MEDIUMINT UNSIGNED NOT NULL,
    film_id SMALLINT UNSIGNED NOT NULL,
    return_date DATETIME NULL,
    PRIMARY KEY (rental_id, inventory_id),
    CONSTRAINT fk_ri_rental FOREIGN KEY (rental_id) REFERENCES rentals (rental_id),
    CONSTRAINT fk_ri_film FOREIGN KEY (film_id) REFERENCES film (film_id)
);

-- Populate normalized 2NF tables from the 1NF stage
INSERT IGNORE INTO customer (customer_id, customer_name)
SELECT DISTINCT customer_id, customer_name
FROM rental_1nf;

INSERT IGNORE INTO staff (staff_id, staff_name)
SELECT DISTINCT staff_id, staff_name
FROM rental_1nf;

INSERT IGNORE INTO film (film_title)
SELECT DISTINCT film_title
FROM rental_1nf;

INSERT IGNORE INTO rentals (rental_id, rental_date, customer_id, staff_id)
SELECT DISTINCT rental_id, rental_date, customer_id, staff_id
FROM rental_1nf;

INSERT INTO rental_items (rental_id, inventory_id, film_id, return_date)
SELECT r1.rental_id,
       r1.inventory_id,
       f.film_id,
       r1.return_date
FROM rental_1nf r1
JOIN film f ON f.film_title = r1.film_title;

-- Verify the 2NF result with a join
SELECT r.rental_id,
       r.rental_date,
       c.customer_name,
       s.staff_name,
       ri.inventory_id,
       f.film_title,
       ri.return_date
FROM rental_items ri
JOIN rentals r  ON r.rental_id = ri.rental_id
JOIN customer c ON c.customer_id = r.customer_id
JOIN staff s    ON s.staff_id = r.staff_id
JOIN film f     ON f.film_id = ri.film_id
ORDER BY r.rental_id, ri.inventory_id;

-- Q.5 CTE Basics:
-- a. Write a query using a CTE to retrieve the distinct list of actor names and the number of films they 
-- have acted in from the actor and film_actor tables.

-- ANS-5
WITH Actor_data AS (
SELECT a.actor_id,CONCAT(a.first_name, " ", a.last_name) AS Name, COUNT(fa.film_id) AS Movies_count FROM 
actor a JOIN film_actor fa ON a.actor_id = fa.actor_id GROUP BY a.actor_id, Name)

SELECT distinct(Name), Movies_count FROM Actor_data ORDER BY Name Asc;

-- Q.6 CTE with Joins:
-- Create a CTE that combines information from the film and language tables to display the film title, 
-- language name, and rental rate.

-- ANS-6
WITH film_language_cte AS (
    SELECT
        f.title AS film_title,
        l.name AS language_name,
        f.rental_rate
    FROM film f
    JOIN language l
        ON f.language_id = l.language_id
)
SELECT
    film_title,
    language_name,
    rental_rate
FROM film_language_cte;

-- Q.7 CTE for Aggregation:
-- Write a query using a CTE to find the total revenue generated by each customer (sum of payments) 
-- from the customer and payment tables.

-- ANS-7
WITH customer_revenue AS (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        SUM(p.amount) AS total_revenue
    FROM customer c
    JOIN payment p
        ON c.customer_id = p.customer_id
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name
)
SELECT
    customer_id,
    customer_name,
    total_revenue
FROM customer_revenue
ORDER BY total_revenue DESC;

-- Q.8 CTE with Window Functions:
-- Utilize a CTE with a window function to rank films based on their rental duration from the film table

WITH CTE AS (SELECT title, SUM(rental_duration) AS rental_sum FROM film GROUP BY title)
SELECT title, rental_sum, dense_rank() OVER (ORDER BY rental_sum Desc) AS Ranks FROM CTE;

-- Q.9 CTE and Filtering
-- Create a CTE to list customers who have made more than two rentals, and then join this CTE with the
-- customer table to retrieve additional customer details.

-- ANS-9
WITH frequent_renters AS (
    SELECT
        customer_id,
        COUNT(rental_id) AS total_rentals
    FROM rental
    GROUP BY customer_id
    HAVING COUNT(rental_id) > 2
)
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    c.active,
    fr.total_rentals
FROM frequent_renters fr
JOIN customer c
    ON fr.customer_id = c.customer_id
ORDER BY fr.total_rentals DESC, c.customer_id;

-- Q.10 CTE for Date Calculations:
-- Write a query using a CTE to find the total number of rentals made each month, considering the 
-- rental_date from the rental table.

-- ANS-10
SELECT date_format(rental_date, '%M %Y') AS rental_month, COUNT(rental_id) AS rental_count
FROM rental GROUP BY rental_month;
-- NO CTE NEEDED HERE

-- Q.11 CTE and Self-Join:
-- Create a CTE to generate a report showing pairs of actors who have appeared in the same film
-- together, using the film_actor table

-- ANS.11
WITH co_star_pairs AS (
    SELECT
        fa1.film_id,
        fa1.actor_id AS actor_1_id,
        fa2.actor_id AS actor_2_id
    FROM film_actor fa1
    JOIN film_actor fa2
        ON fa1.film_id = fa2.film_id
       AND fa1.actor_id < fa2.actor_id
)
SELECT
    film_id,
    actor_1_id,
    actor_2_id
FROM co_star_pairs
ORDER BY
    film_id,
    actor_1_id,
    actor_2_id;
    
-- Q.12 CTE for Recursive Search:
-- Implement a recursive CTE to find all employees in the staff table who report to a specific manager,
-- considering the reports_to column

-- ANS- 12
-- There is no reports_to column in the Mavenmovies database,
-- hence, I cannot provide a proper Recursive CTE answer.