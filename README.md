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
