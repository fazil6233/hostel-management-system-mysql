# Hostel Management System (MySQL)

A relational database project that manages hostel operations: students, rooms, room allocation, fee payments and complaints. It replaces paper registers with a structured MySQL database

## Hostel Management ER Diagram
<p align="center">
  <img src="images/hostel_management_er_diagram.png" width="900" alt="Hostel Management ER Diagram">
</p>

## Features
- Store student details along with guardian information
- Manage multiple hostels (boys and girls) with warden details
- Track rooms by floor, capacity, type (AC / Non-AC) and rent
- Allocate rooms to students and keep the full stay history
- Record fees (rent, mess, deposit) with payment status
- Log and track student complaints until they are resolved
- Includes a view, a trigger and a stored procedure

## Database Tables
|Table|	Description| 
|---|---|
|hostels|	Hostel name, type, floors and warden details|
|students|	Personal, guardian and course details|
|rooms	|Rooms in each hostel with capacity, type and rent|
|allocations|	Links students to rooms (check-in / check-out history)|
|fees	|Fee amount, amount paid, payment date, mode and status|
|complaints|	Complaints raised by students and their status|


## Relationships
- One hostel has many rooms (1:N)
- One room can have many allocations, and one student can have many allocations over time (M:N through allocations)
- One student has many fees (1:N)
- One student can raise many complaints, and a complaint can refer to a room (1:N)

## Tools & Technologies Used

|**Category**|	  **Tool**|
|---|---|
|Database	|        MySQL|
|Language |         SQL (DDL & DML)|
|Client/IDE	  |    MySQL Workbench / MySQL CLI|
|Version Control |	Git & GitHub|


## Database Design

## **1. Hostels Table**
|Column|	Type|	Description|   
|---|---|---|
|hostel_id|	INT|	Primary Key – Unique hostel identifier (AUTO_INCREMENT)|
|hostel_name	|VARCHAR(50)|	Name of the hostel (NOT NULL, UNIQUE)|
|type|	ENUM('Boys','Girls')|	Whether the hostel is for boys or girls (NOT NULL)|
|total_floors|	INT|	Number of floors in the hostel (must be greater than 0)|
|warden_name|	VARCHAR(100)|	Name of the warden in charge (NOT NULL)|
|warden_phone	|VARCHAR(15)	|Warden's contact number (NOT NULL)|

## **2. Students Table**
|Column|	Type	|Description|
|---|---|---|
|student_id|	INT|	Primary Key – Unique student identifier (AUTO_INCREMENT)|
|name	|VARCHAR(100)|	Student's full name (NOT NULL)|
|gender|	ENUM('M','F','Other')	|Student's gender (NOT NULL)|
|phone	|VARCHAR(15)	|Student's contact number (UNIQUE)|
|email	|VARCHAR(100)	|Student's email address (UNIQUE)|
|address|	VARCHAR(200)|	Student's home address|
|guardian_name|	VARCHAR(100)	|Name of the student's parent or guardian|
|guardian_phone|	VARCHAR(15)	|Guardian's contact number|
|course	|VARCHAR(50)|	Course the student is enrolled in|
|join_date|	DATE	|Date the student joined the hostel|

## **3. Rooms Table**
|Column|	Type	|Description|
|---|---|---|
|room_id	|INT	|Primary Key – Unique room identifier (AUTO_INCREMENT)|
|hostel_id	|INT|	Foreign Key – References hostels(hostel_id) (NOT NULL)|
|room_number	|VARCHAR(10)|	Room number inside the hostel (NOT NULL, unique per hostel)|
|floor	|INT|	Floor on which the room is located|
|capacity|	INT|	Maximum number of students the room can hold (NOT NULL, must be greater than 0)|
|room_type|	ENUM('AC','Non-AC')|	Type of room (default: Non-AC)|
|rent|	DECIMAL(10,2)	|Monthly rent of the room (NOT NULL)|

## **4. Allocations Table**
|Column	|Type|	Description|
|---|---|---|
|allocation_id|	INT	|Primary Key – Unique allocation identifier (AUTO_INCREMENT)|
|student_id	|INT	|Foreign Key – References students(student_id) (NOT NULL)|
|room_id	|INT|	Foreign Key – References rooms(room_id) (NOT NULL)|
|check_in_date	|DATE|	Date the student moved into the room (NOT NULL)|
|check_out_date	|DATE	|Date the student left the room (NULL if still staying)|
|status	|ENUM('Active','Vacated')|	Current status of the allocation (default: Active)|

## **5. Fees Table**
|Column|	Type|	Description|
|---|---|---|
|fee_id|	INT	|Primary Key – Unique fee identifier (AUTO_INCREMENT)|
|student_id	|INT	|Foreign Key – References students(student_id) (NOT NULL)|
|fee_type	|ENUM('Rent','Mess','Deposit')	|Type of fee charged (NOT NULL)|
|amount	|DECIMAL(10,2)	|Total fee amount (NOT NULL, must be greater than 0)|
|amount_paid	|DECIMAL(10,2)|	Amount paid so far (default: 0)|
|due_date	|DATE	|Last date to pay the fee (NOT NULL)|
|payment_date	|DATE|	Date the payment was made (NULL if unpaid)|
|payment_mode	|ENUM('Cash','UPI','Card','Bank Transfer')|	Mode of payment used|
status	|ENUM('Pending','Partial','Paid')	|Payment status of the fee (default: Pending)|

## **6. Complaints Table**
|Column|	Type|	Description|
|---|---|---|
|complaint_id	|INT|	Primary Key – Unique complaint identifier (AUTO_INCREMENT)|
|student_id	|INT|	Foreign Key – References students(student_id) (NOT NULL)|
|room_id	|INT	|Foreign Key – References rooms(room_id) (NULL allowed)|
|category|	ENUM('Electrical','Plumbing','Cleaning','Food','Furniture','Other')|	Type of complaint (NOT NULL)|
|description	|VARCHAR(255)	|Details of the problem|
|date_raised|	DATE	|Date the complaint was submitted (NOT NULL)|
|status|	ENUM('Open','In Progress','Resolved')|	Current status of the complaint (default: Open)|
|resolved_date|	DATE|	Date the complaint was resolved (NULL if unresolved)|


## SQL QUERIES AND OUTPUT

### Q1.  Display the total number of customers registered on each date.

Query:
SELECT DATE(created_at) AS registration_date, COUNT(customer_id) AS total_customers FROM customer GROUP BY DATE(created_at);

<img src="images/q1.png" alt="Q1" width="250" height='400'/> &nbsp;

---

### Q2.  Find the total number of products listed by each seller.

Query:
SELECT s.seller_id,s.seller_name,COUNT(p.product_id) AS total_products FROM seller s LEFT JOIN product p ON s.seller_id = p.seller_id GROUP BY s.seller_id, s.seller_name;

<img src="images/q2.png" alt="Q2" width="250" height='400'/> &nbsp;

---

### Q3.  Display the average price of products for each seller.

Query:
SELECT s.seller_id, s.seller_name, ROUND(AVG(p.price), 2) AS avg_price FROM seller s JOIN product p ON s.seller_id = p.seller_id GROUP BY s.seller_id, s.seller_name;

<img src="images/q3.png" alt="Q3" width="250" height='400'/> &nbsp;

---

### Q4.  Find the total number of orders placed by each customer.

Query:
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders FROM customer c LEFT JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.customer_name;

<img src="images/q4.png" alt="Q4" width="250" height='400'/> &nbsp;

---

### Q5.   Display the total sales revenue generated by each seller.

Query:
SELECT s.seller_id, s.seller_name, SUM(oi.subtotal) AS total_revenue FROM seller s JOIN product p ON s.seller_id = p.seller_id JOIN order_items oi ON p.product_id = oi.product_id GROUP BY s.seller_id, s.seller_name;

<img src="images/q5.png" alt="Q5" width="250" height='400'/> &nbsp;

---

### Q6.   Find the total quantity sold for each product.

Query:
SELECT p.product_id, p.product_name, SUM(oi.quantity) AS total_quantity_sold FROM product p JOIN order_items oi ON p.product_id = oi.product_id GROUP BY p.product_id, p.product_name;

<img src="images/q6.png" alt="Q6" width="250" height='400'/> &nbsp;

---

### Q7.   Display the total payment amount received through each payment method.

Query:
SELECT payment_method, SUM(amount) AS total_amount FROM payment GROUP BY payment_method;

<img src="images/q7.png" alt="Q7" width="250" height='400'/> &nbsp;

---

### Q8.   Find the number of orders placed on each order date.

Query:
SELECT DATE(order_date) AS order_day, COUNT(order_id) AS total_orders FROM orders GROUP BY DATE(order_date);

<img src="images/q8.png" alt="Q8" width="250" height='400'/> &nbsp;

---

### Q9.    Display the total order amount for each customer

Query:
SELECT c.customer_id, c.customer_name, SUM(o.total_amount) AS total_order_amount FROM customer c JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.customer_name;

<img src="images/q9.png" alt="Q9" width="250" height='400'/> &nbsp;

---

### Q10.    Find the number of payments under each payment status.

Query:
SELECT payment_status, COUNT(payment_id) AS total_payments FROM payment GROUP BY payment_status;

<img src="images/q10.png" alt="Q10" width="250" height='400'/> &nbsp;

---

### Q11.   Display customer names along with their order IDs.

Query:
SELECT c.customer_name, o.order_id FROM customer c JOIN orders o ON c.customer_id = o.customer_id;

<img src="images/q11.png" alt="Q11" width="250" height='400'/> &nbsp;

---

### Q12.    Display customer names, order IDs, order dates, and order amounts.

Query:
SELECT c.customer_name, o.order_id, o.order_date, o.total_amount AS order_amount FROM customer c JOIN orders o ON c.customer_id = o.customer_id;

<img src="images/q12.png" alt="Q12" width="250" height='400'/> &nbsp;

---

### Q13.     Display product names along with their seller names

Query:
SELECT p.product_name, s.seller_name FROM product p JOIN seller s ON p.seller_id = s.seller_id;

<img src="images/q13.png" alt="Q13" width="250" height='400'/> &nbsp;

---

### Q14.     Display order IDs, customer names, and payment amounts

Query:
SELECT o.order_id, c.customer_name, pay.amount AS payment_amount FROM orders o JOIN customer c ON o.customer_id = c.customer_id JOIN payment pay ON o.order_id = pay.order_id;

<img src="images/q14.png" alt="Q14" width="250" height='400'/> &nbsp;

---

### Q15.       Display product names, quantities, unit prices, and subtotals from ORDER_ITEMS.

Query:
SELECT p.product_name, oi.quantity, oi.unit_price, oi.subtotal FROM order_items oi JOIN product p ON oi.product_id = p.product_id;

<img src="images/q15.png" alt="Q15" width="250" height='400'/> &nbsp;

---

### Q16.        Display customer names, product names, and quantities of products they purchased.

Query:
SELECT c.customer_name, p.product_name, oi.quantity FROM customer c JOIN orders o ON c.customer_id = o.customer_id JOIN order_items oi ON o.order_id = oi.order_id JOIN product p ON oi.product_id = p.product_id;

<img src="images/q16.png" alt="Q16" width="250" height='400'/> &nbsp;

---

### Q17.       Display seller names along with the products they sell.

Query:
SELECT s.seller_name, p.product_name FROM seller s JOIN product p ON s.seller_id = p.seller_id;

<img src="images/q17.png" alt="Q17" width="250" height='400'/> &nbsp;

---

### Q18.       Display customer names, order IDs, product names, and payment statuses.

Query:
SELECT c.customer_name, o.order_id, p.product_name, pay.payment_status FROM customer c JOIN orders o ON c.customer_id = o.customer_id JOIN order_items oi ON o.order_id = oi.order_id JOIN product p ON oi.product_id = p.product_id JOIN payment pay ON o.order_id = pay.order_id;

<img src="images/q18.png" alt="Q18" width="250" height='400'/> &nbsp;

---

### Q19.       Display all customers along with their orders, including customers who have not placed any orders

Query:
SELECT c.customer_id, c.customer_name, o.order_id, o.order_date, o.total_amount FROM customer c LEFT JOIN orders o ON c.customer_id = o.customer_id;

<img src="images/q19.png" alt="Q19" width="250" height='400'/> &nbsp;

---

### Q20.        Display seller names, product names, order IDs, and quantities sold

Query:
SELECT s.seller_name, p.product_name, oi.order_id, oi.quantity FROM seller s JOIN product p ON s.seller_id = p.seller_id JOIN order_items oi ON p.product_id = oi.product_id;

<img src="images/q20.png" alt="Q20" width="250" height='400'/> &nbsp;

---

### Q21.         Find products whose price is greater than the average price of all products.

Query:
SELECT product_id, product_name, price FROM product WHERE price > (SELECT AVG(price) FROM product);

<img src="images/q21.png" alt="Q21" width="250" height='400'/> &nbsp;

---

### Q22.          Find customers who have placed at least one order.

Query:
SELECT customer_id, customer_name FROM customer WHERE customer_id IN (SELECT customer_id FROM orders);

<img src="images/q22.png" alt="Q22" width="250" height='400'/> &nbsp;

---

### Q23.         Find products whose price is greater than the price of every product supplied by a specified seller.

Query:
SELECT product_id, product_name, price, seller_id FROM product WHERE price > ALL (SELECT price FROM product WHERE seller_id = 1);

<img src="images/q23.png" alt="Q23" width="250" height='400'/> &nbsp;

---

### Q24.        Display customers who have placed more orders than the average number of orders per customer.

Query:
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders FROM customer c JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.customer_name HAVING COUNT(o.order_id) > (SELECT AVG(order_count) FROM (SELECT COUNT(order_id) AS order_count FROM orders GROUP BY customer_id) AS t);

<img src="images/q24.png" alt="Q24" width="250" height='400'/> &nbsp;

---

### Q25.        Find sellers who sell at least one product priced higher than the overall average product price

Query:
SELECT seller_id, seller_name FROM seller WHERE seller_id IN (SELECT seller_id FROM product WHERE price > (SELECT AVG(price) FROM product));

<img src="images/q25.png" alt="Q25" width="250" height='400'/> &nbsp;

---

### Q26.        Find the customer who placed the highest-value order.

Query:
SELECT c.customer_id, c.customer_name, o.order_id, o.total_amount FROM customer c JOIN orders o ON c.customer_id = o.customer_id WHERE o.total_amount = (SELECT MAX(total_amount) FROM orders);

<img src="images/q26.png" alt="Q26" width="250" height='400'/> &nbsp;

---

### Q27.         Display products that have never been ordered

Query:
SELECT p.product_id, p.product_name FROM product p WHERE NOT EXISTS (SELECT 1 FROM order_items oi WHERE oi.product_id = p.product_id);

<img src="images/q27.png" alt="Q27" width="250" height='400'/> &nbsp;

---

### Q28.         Find orders whose total amount is greater than the average order amount.

Query:
SELECT order_id, customer_id, total_amount FROM orders WHERE total_amount > (SELECT AVG(total_amount) FROM orders);

<img src="images/q28.png" alt="Q28" width="250" height='400'/> &nbsp;

---

### Q29.        Find customers whose total order spending is greater than the average total spending per customer.

Query:
SELECT c.customer_id, c.customer_name, SUM(o.total_amount) AS total_spent FROM customer c JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id, c.customer_name HAVING SUM(o.total_amount) > (SELECT AVG(customer_total) FROM (SELECT SUM(total_amount) AS customer_total FROM orders GROUP BY customer_id) AS t);

<img src="images/q29.png" alt="Q29" width="250" height='400'/> &nbsp;

---

### Q30.        Find the second-highest-priced product using a subquery.

Query:
SELECT product_id, product_name, price FROM product WHERE price = (SELECT MAX(price) FROM product WHERE price < (SELECT MAX(price) FROM product));

<img src="images/q30.png" alt="Q30" width="250" height='400'/> &nbsp;

---


