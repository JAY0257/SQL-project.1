DataDigger -- SQL Database Project
Overview
DataDigger is a MySQL database project for managing customers,
orders, products, and order details. The SQL script creates the database
and its tables, inserts sample records, and demonstrates common SQL
operations such as retrieving, updating, deleting, sorting, joining, and
aggregating data.
Database Structure
The project contains four tables:
  Table                               Purpose
  Customers                         Stores customer names, email
addresses, and addresses.

  Orders                            Stores customer orders, order
dates, and total amounts.

  Products                          Stores product names, prices, and
stock quantities.
OrderDetails                      Stores the products and quantities
associated with each order.
Table relationships
- Orders.CustomerID references Customers.CustomerID.
- OrderDetails.OrderID references Orders.OrderID.
- OrderDetails.ProductID references Products.ProductID.
- The foreign keys use ON DELETE CASCADE, so deleting a referenced
  customer or order can also delete related records.
Requirements
- MySQL Server
- A MySQL client such as MySQL Workbench or the MySQL command-line
  client
How to Run
1. Open the SQL script (SQL Pro1.sql) in MySQL Workbench or another
   MySQL client.
2. Connect to your MySQL server.
3. Execute the script.
4. The script creates and selects the DataDigger database, creates
   the four tables, inserts sample data, and runs example queries.
You can also run it from a terminal:
mysql -u your_username -p < "SQL Pro1.sql"
Replace your_username with your MySQL username.
Operations and Queries Included
1. Customers
- Insert five sample customer records.
- Retrieve all customer details.
- Update a customer's address.
- Delete a customer by CustomerID.
- Find customers whose name is Jay.
2. Orders
- Insert five sample orders.
- Retrieve orders for a specific customer.
- Update an order's total amount.
- Delete an order by OrderID.
- Find orders placed in the last 30 days.
- Calculate the highest, lowest, and average order amounts using
  MAX(), MIN(), and AVG().
3. Products
- Insert five sample products.
- Sort products by price in descending order.
- Update a product's price.
- Delete products with zero stock.
- Find products priced between ₹500 and ₹2,000.
- Find the maximum and minimum product prices using MAX() and
  MIN().
- Retrieve the complete rows for the most expensive and cheapest
  products.
4. Order Details and Analysis
- Insert five sample order-detail records.
- Retrieve details for a specific order.
- Calculate total revenue from order-detail subtotals using SUM().
- Find the top three products by total quantity ordered using JOIN,
  GROUP BY, ORDER BY, and LIMIT.
- Count how many order-detail records exist for a specific product
  using COUNT().
SQL Concepts Demonstrated
- Database and table creation: CREATE DATABASE, CREATE TABLE
- Data insertion: INSERT INTO
- Data retrieval and filtering: SELECT, WHERE, BETWEEN
- Data modification: UPDATE
- Data deletion: DELETE
- Sorting: ORDER BY
- Aggregate functions: SUM(), MAX(), MIN(), AVG(), COUNT()
- Table relationships: primary keys and foreign keys
- Joins and grouping: JOIN, GROUP BY
- Result limiting: LIMIT
- Date calculations: CURDATE() and INTERVAL
Important Notes
- The script contains UPDATE and DELETE statements. Review them
  before execution, especially when using a database that contains
  data you want to keep.
- The sample script deletes customer CustomerID = 5, order
  OrderID = 104, and products whose Stock = 0.
- Because the foreign keys use ON DELETE CASCADE, deleting a parent
  record can remove related child records.
- The sample orders use CURDATE() and relative date intervals, so
  their dates depend on the day the script is executed.
- The sample data and queries are intended for practice and
  demonstration.
Project File
- SQL Pro1.sql --- SQL script containing the database schema, sample
  data, and practice queries.
Learning Outcome
This project provides hands-on practice with relational database design
and commonly used MySQL commands. It also introduces basic sales and
order analysis through aggregate functions and joins
