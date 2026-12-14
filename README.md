# Student Management Database

## Project Overview

This project demonstrates the creation and management of a Student Management Database using MySQL.

The database stores information about students, courses, and student enrollments.

## Technologies Used

- MySQL 8.4.3
- Laragon
- phpMyAdmin

## Database Name

`student_management`

## Database Tables

1. `students` – stores student information.
2. `courses` – stores course information.
3. `enrollments` – stores student enrollment records.

## Project Structure

```text
Student_Management_Project/
├── database/
│   ├── database.sql
│   ├── seed.sql
│   ├── operations.sql
│   └── verify.sql
├── screenshots/
├── README.md
├── Database_Report.pdf
└── student_management.sql
```

## SQL Operations

### DDL
- CREATE DATABASE
- CREATE TABLE
- ALTER TABLE

### DML
- INSERT
- UPDATE
- DELETE

### Data Retrieval
- SELECT
- JOIN

## How to Use

1. Start MySQL using Laragon.
2. Open phpMyAdmin.
3. Import or execute `database/database.sql` in a fresh database environment.
4. Execute `database/seed.sql` to insert sample records.
5. Execute `database/operations.sql` to demonstrate data modification.
6. Execute `database/verify.sql` to check the database results.

**Important:** The setup and seed scripts are intended for a fresh database. Do not execute them again against an already populated database without first preparing a fresh database.

## Screenshots

The screenshots folder contains evidence of database creation, table structures, SQL commands, and query results.

## Conclusion

This project demonstrates basic database creation, data manipulation, and data retrieval using MySQL.