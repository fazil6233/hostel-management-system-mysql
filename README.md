<img src="images/hostel_management.png"  width="1000"/>

# Hostel Management System (MySQL)

A relational database project that manages hostel operations: students, rooms, room allocation, fee payments and complaints. It replaces paper registers with a structured MySQL database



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

## Hostel Management ER Diagram
<p align="center">
  <img src="images/er_diagram.png" width="900" alt="Hostel Management ER Diagram">
</p>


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

### Q1.  Display the total number of students who joined on each date.

Query:
SELECT join_date, COUNT(student_id) AS total_students FROM students GROUP BY join_date;

<img src="images/q1.png" alt="Q1" width="250" height='400'/> &nbsp;

---

### Q2.  Find the total number of rooms in each hostel.

Query:
SELECT h.hostel_id, h.hostel_name, COUNT(r.room_id) AS total_rooms FROM hostels h LEFT JOIN rooms r ON h.hostel_id = r.hostel_id GROUP BY h.hostel_id, h.hostel_name;

<img src="images/q2.png" alt="Q2" width="250" height='400'/> &nbsp;

---

### Q3.  Display the average room rent for each hostel.

Query:
SELECT h.hostel_id, h.hostel_name, ROUND(AVG(r.rent), 2) AS avg_rent FROM hostels h JOIN rooms r ON h.hostel_id = r.hostel_id GROUP BY h.hostel_id, h.hostel_name;

<img src="images/q3.png" alt="Q3" width="250" height='400'/> &nbsp;

---

### Q4.  Find the total number of room allocations for each student.

Query:
SELECT s.student_id, s.name, COUNT(a.allocation_id) AS total_allocations FROM students s LEFT JOIN allocations a ON s.student_id = a.student_id GROUP BY s.student_id, s.name;


<img src="images/q4.png" alt="Q4" width="250" height='400'/> &nbsp;

---

### Q5.   Display the total fees collected from the students currently staying in each hostel

Query:
SELECT h.hostel_id, h.hostel_name, SUM(f.amount_paid) AS total_collected FROM hostels h JOIN rooms r ON h.hostel_id = r.hostel_id JOIN allocations a ON r.room_id = a.room_id JOIN fees f ON a.student_id = f.student_id WHERE a.status = 'Active' GROUP BY h.hostel_id, h.hostel_name;

<img src="images/q5.png" alt="Q5" width="250" height='400'/> &nbsp;

---

### Q6.   Find the total amount paid by each student.

Query:
SELECT s.student_id, s.name, SUM(f.amount_paid) AS total_paid FROM students s JOIN fees f ON s.student_id = f.student_id GROUP BY s.student_id, s.name;

<img src="images/q6.png" alt="Q6" width="250" height='400'/> &nbsp;

---

### Q7.  Display the total amount received through each payment mode.

Query:
SELECT payment_mode, SUM(amount_paid) AS total_amount FROM fees WHERE payment_mode IS NOT NULL GROUP BY payment_mode;

<img src="images/q7.png" alt="Q7" width="250" height='400'/> &nbsp;

---

### Q8.  Find the number of complaints raised on each date.

Query:
SELECT date_raised, COUNT(complaint_id) AS total_complaints FROM complaints GROUP BY date_raised;

<img src="images/q8.png" alt="Q8" width="250" height='400'/> &nbsp;

---

### Q9.  Display the total fee amount charged to each student.

Query:
SELECT s.student_id, s.name, SUM(f.amount) AS total_fee_amount FROM students s JOIN fees f ON s.student_id = f.student_id GROUP BY s.student_id, s.name;

<img src="images/q9.png" alt="Q9" width="250" height='400'/> &nbsp;

---

### Q10.   Find the number of fee records under each fee status.

Query:
SELECT status, COUNT(fee_id) AS total_fees FROM fees GROUP BY status;

<img src="images/q10.png" alt="Q10" width="250" height='400'/> &nbsp;

---

### Q11.   Display student names along with their room IDs.

Query:
SELECT s.name, a.room_id FROM students s JOIN allocations a ON s.student_id = a.student_id;

<img src="images/q11.png" alt="Q11" width="250" height='400'/> &nbsp;

---

### Q12.   Display student names, room IDs, check-in dates, and allocation statuses.

Query:
SELECT s.name, a.room_id, a.check_in_date, a.status FROM students s JOIN allocations a ON s.student_id = a.student_id;

<img src="images/q12.png" alt="Q12" width="250" height='400'/> &nbsp;

---

### Q13.   Display room numbers along with their hostel names.

Query:
SELECT r.room_number, h.hostel_name FROM rooms r JOIN hostels h ON r.hostel_id = h.hostel_id;

<img src="images/q13.png" alt="Q13" width="250" height='400'/> &nbsp;

---

### Q14.   Display fee IDs, student names, and amounts paid.

Query:
SELECT f.fee_id, s.name, f.amount_paid FROM fees f JOIN students s ON f.student_id = s.student_id;

<img src="images/q14.png" alt="Q14" width="250" height='400'/> &nbsp;

---

### Q15.     Display hostel names, room numbers, capacities, room types, and rents from ROOMS.

Query:
SELECT h.hostel_name, r.room_number, r.capacity, r.room_type, r.rent FROM rooms r JOIN hostels h ON r.hostel_id = h.hostel_id;

<img src="images/q15.png" alt="Q15" width="250" height='400'/> &nbsp;

---

### Q16.      Display student names, hostel names, and room numbers where they currently stay.

Query:
SELECT s.name, h.hostel_name, r.room_number FROM students s JOIN allocations a ON s.student_id = a.student_id JOIN rooms r ON a.room_id = r.room_id JOIN hostels h ON r.hostel_id = h.hostel_id WHERE a.status = 'Active';

<img src="images/q16.png" alt="Q16" width="250" height='400'/> &nbsp;

---

### Q17.     Display warden names along with the room numbers of their hostels.

Query:
SELECT h.warden_name, r.room_number FROM hostels h JOIN rooms r ON h.hostel_id = r.hostel_id;

<img src="images/q17.png" alt="Q17" width="250" height='400'/> &nbsp;

---

### Q18.     Display student names, room numbers, complaint categories, and complaint statuses.

Query:
SELECT s.name, r.room_number, c.category, c.status FROM students s JOIN complaints c ON s.student_id = c.student_id JOIN rooms r ON c.room_id = r.room_id;

<img src="images/q18.png" alt="Q18" width="250" height='400'/> &nbsp;

---

### Q19.    Display all students along with their allocations, including students who have no allocation.

Query:
SELECT s.student_id, s.name, a.allocation_id, a.room_id, a.check_in_date, a.status FROM students s LEFT JOIN allocations a ON s.student_id = a.student_id;

<img src="images/q19.png" alt="Q19" width="250" height='400'/> &nbsp;

---

### Q20.      Display hostel names, room numbers, student names, and check-in dates.

Query:
SELECT h.hostel_name, r.room_number, s.name, a.check_in_date FROM hostels h JOIN rooms r ON h.hostel_id = r.hostel_id JOIN allocations a ON r.room_id = a.room_id JOIN students s ON a.student_id = s.student_id;

<img src="images/q20.png" alt="Q20" width="250" height='400'/> &nbsp;

---

### Q21.      Find rooms whose rent is greater than the average rent of all rooms.

Query:
SELECT room_id, hostel_id, room_number, rent FROM rooms WHERE rent > (SELECT AVG(rent) FROM rooms);

<img src="images/q21.png" alt="Q21" width="250" height='400'/> &nbsp;

---

### Q22.        Find students who have raised at least one complaint.

Query:
SELECT student_id, name FROM students WHERE student_id IN (SELECT student_id FROM complaints);

<img src="images/q22.png" alt="Q22" width="250" height='400'/> &nbsp;

---

### Q23.         Find rooms whose rent is greater than the rent of every room in a specified hostel (hostel 1 here).

Query:
SELECT room_id, hostel_id, room_number, rent FROM rooms WHERE rent > ALL (SELECT rent FROM rooms WHERE hostel_id = 1);

<img src="images/q23.png" alt="Q23" width="250" height='400'/> &nbsp;

---

### Q24.       Display students who have more allocations than the average number of allocations per student.

Query:
SELECT s.student_id, s.name, COUNT(a.allocation_id) AS total_allocations FROM students s JOIN allocations a ON s.student_id = a.student_id GROUP BY s.student_id, s.name HAVING COUNT(a.allocation_id) > (SELECT AVG(alloc_count) FROM (SELECT COUNT(allocation_id) AS alloc_count FROM allocations GROUP BY student_id) AS t);

<img src="images/q24.png" alt="Q24" width="250" height='400'/> &nbsp;

---

### Q25.       Find hostels that have at least one room with rent higher than the overall average rent.

Query:
SELECT hostel_id, hostel_name FROM hostels WHERE hostel_id IN (SELECT hostel_id FROM rooms WHERE rent > (SELECT AVG(rent) FROM rooms));

<img src="images/q25.png" alt="Q25" width="250" height='400'/> &nbsp;

---

### Q26.        Find the student who made the highest single payment.

Query:
SELECT s.student_id, s.name, f.fee_type, f.amount_paid FROM students s JOIN fees f ON s.student_id = f.student_id WHERE f.amount_paid = (SELECT MAX(amount_paid) FROM fees);

<img src="images/q26.png" alt="Q26" width="250" height='400'/> &nbsp;

---

### Q27.        Display rooms that have never been allocated.

Query:
SELECT r.room_id, r.room_number FROM rooms r WHERE NOT EXISTS (SELECT 1 FROM allocations a WHERE a.room_id = r.room_id);

<img src="images/q27.png" alt="Q27" width="250" height='400'/> &nbsp;

---

### Q28.        Find fees whose amount is greater than the average fee amount.

Query:
SELECT fee_id, student_id, fee_type, amount FROM fees WHERE amount > (SELECT AVG(amount) FROM fees);

<img src="images/q28.png" alt="Q28" width="250" height='400'/> &nbsp;

---

### Q29.       Find students whose total fee amount is greater than the average total fee amount per student.

Query:
SELECT s.student_id, s.name, SUM(f.amount) AS total_fee FROM students s JOIN fees f ON s.student_id = f.student_id GROUP BY s.student_id, s.name HAVING SUM(f.amount) > (SELECT AVG(student_total) FROM (SELECT SUM(amount) AS student_total FROM fees GROUP BY student_id) AS t);

<img src="images/q29.png" alt="Q29" width="250" height='400'/> &nbsp;

---

### Q30.        Find the second-highest room rent using a subquery.
Query:
SELECT room_id, hostel_id, room_number, rent FROM rooms WHERE rent = (SELECT MAX(rent) FROM rooms WHERE rent < (SELECT MAX(rent) FROM rooms));

<img src="images/q30.png" alt="Q30" width="250" height='400'/> &nbsp;

---

## Advantages

- **Centralised data**: Hostels, students, rooms, allocations, fees and complaints are stored in one database instead of separate registers.
- **Less redundancy**: Tables are linked by foreign keys, so each piece of data is stored only once.
- **Data integrity**: PRIMARY KEY, UNIQUE, NOT NULL, CHECK and ENUM constraints block invalid data.
- **Room history**: The allocations table records check-in and check-out dates and an Active/Vacated status.
- **Fee and complaint tracking**: Payments (Pending/Partial/Paid) and complaints (Open/In Progress/Resolved) can be tracked and reported.
- **Fast reporting**: SQL joins, sub queries and window functions give quick reports such as vacant rooms and hostel-wise collections.

---

## Limitations

- **No user interface**: The system works only through SQL, with no front end or login screen.
- **No security or user roles**: There is no authentication, and sensitive data is stored as plain text.
- **Capacity not enforced**: More students than a room's capacity can be allocated to it.
- **Overlapping allocations**: A student can have two Active rooms at the same time.
- **Manual fee handling**: Fee status and amounts must be updated by hand, with no automatic fee generation or late fines.
- **Limited scope and no audit trail**: Visitors, attendance and mess menus are not covered, and changes to records are not logged.

---

## Future Scope

- **Web or mobile app**: Build a front end with separate logins for admin, warden and student.
- **Triggers and stored procedures**: Block over-capacity allocations and update fee status automatically.
- **Automated fee management**: Generate monthly fees, send due reminders and issue receipts.
- **Online payments**: Integrate UPI or card payments and store each payment as a separate transaction.
- **More modules**: Add visitor logs, attendance, leave requests, mess management and maintenance records.
- **Dashboards and security**: Show occupancy and collection charts, and add encryption, role-based access and backups.

---
## Conclusion

The Hostel Management System replaces manual registers with a structured MySQL database that keeps hostel, student, room, fee and complaint data consistent and easy to report on. It still needs a user interface, automatic rules and online payments, and adding these would make it a complete application for daily hostel administration.




