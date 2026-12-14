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

