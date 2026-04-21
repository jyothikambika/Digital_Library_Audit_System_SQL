# 📚 Digital Library Audit System (SQL Project)

## 📌 Project Overview

The Digital Library Audit System is a SQL-based project designed to manage and analyze library operations. It tracks books, students, and issued records while enabling auditing features like overdue detection, borrowing analysis, and inactive user identification.

This project demonstrates practical usage of database design, SQL joins, aggregation, and data management operations.

---

## 🗂️ Database Name

`DigitalLibraryAudit5`

---

## 🏗️ Database Structure

### 1️⃣ Books Table

Stores details of books available in the library.

| Column Name | Data Type | Description      |
| ----------- | --------- | ---------------- |
| Book_id     | INT (PK)  | Unique book ID   |
| Book_Title  | VARCHAR   | Name of the book |
| Author_Name | VARCHAR   | Author name      |
| Category    | VARCHAR   | Book category    |

---

### 2️⃣ Students Table

Stores student information.

| Column Name   | Data Type | Description        |
| ------------- | --------- | ------------------ |
| student_id    | INT (PK)  | Unique student ID  |
| Student_name  | VARCHAR   | Student name       |
| Email         | VARCHAR   | Email address      |
| last_activity | DATE      | Last activity date |

---

### 3️⃣ IssuedBooks Table

Tracks issued books and return status.

| Column Name | Data Type | Description         |
| ----------- | --------- | ------------------- |
| issue_id    | INT (PK)  | Unique issue ID     |
| book_id     | INT (FK)  | References Books    |
| student_id  | INT (FK)  | References Students |
| issue_date  | DATE      | Issue date          |
| return_date | DATE      | Return date         |

---

## 🔑 Key Features

* 📖 Book Management
* 👨‍🎓 Student Tracking
* 🔄 Issue & Return Monitoring
* ⏰ Overdue Book Detection
* 📊 Category-wise Borrow Analysis
* 🧾 Audit Reporting using SQL

---

## 📊 SQL Concepts Used

* Basic Queries: SELECT, COUNT, DISTINCT
* Joins: INNER JOIN
* Filtering: WHERE, HAVING
* Aggregation: GROUP BY, COUNT()
* Date Functions: CURRENT_DATE, DATEDIFF()
* Data Operations: INSERT, UPDATE, DELETE
* Table Operations: ALTER TABLE
* Views: CREATE VIEW

---

## 🔄 CRUD Operations Demonstrated

* ✅ INSERT – Add books, students, issued records
* ✅ UPDATE – Modify student email and return dates
* ✅ DELETE – Remove records with foreign key handling
* ✅ ALTER – Add, modify, and drop columns

---

## 🚀 How to Run

1. Open MySQL / SQL Workbench
2. Copy the SQL script into a new query file
3. Execute step-by-step:

   * Create database
   * Create tables
   * Insert data
   * Run queries

---

## 🎯 Learning Outcomes

* Understanding of Relational Database Design
* Hands-on experience with SQL Joins and Aggregations
* Ability to perform data auditing and analysis
* Exposure to real-world database scenarios

---

## 📌 Conclusion

This project simulates a real-world library management and audit system, showcasing how SQL can be used to manage data efficiently and generate meaningful insights.

---

## 👨‍💻 Author

R.Jyothi Kambika

---
