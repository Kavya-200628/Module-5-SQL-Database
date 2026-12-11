# College Event Registration Database (Module 5 – SQL & Database)

## Project Overview
A normalized relational database design and SQL script suite for a **College Event Registration Database**. Built around **3rd Normal Form (3NF)** principles, this project models college departments, students, campus venues, events, student registrations, and post-event feedback, accompanied by seed data, reporting queries, views, and stored procedures.

## Database Schema & Entity Relationships
- **`Departments`**: Stores academic departments (`CSE`, `IT`, `ECE`, `MECH`) and department heads.
- **`Students`**: Stores student profiles linked to `Departments` (`1:N`), enforcing unique roll numbers and emails.
- **`Venues`**: Stores campus auditoriums, halls, and labs with seating capacities.
- **`Events`**: Tracks college events hosted by a `Department` at a `Venue`, with category, schedule, fee, and capacity rules.
- **`EventRegistrations`**: Resolves the Many-to-Many (`M:N`) relationship between `Students` and `Events`, enforcing a composite `UNIQUE(StudentId, EventId)` constraint so a student cannot register twice for the same event.
- **`EventFeedback`**: Captures 1–5 star ratings and comments tied `1:1` to valid registrations.

## Features
- **Referential Integrity & Constraints**: Primary keys, foreign keys, `UNIQUE` constraints, and `CHECK` constraints for ratings, capacities, and valid status transitions.
- **Performance Indexing**: Non-clustered indexes on foreign keys and event dates for fast joins and date filtering.
- **Analytical Reporting Queries**: Revenue summaries, seat availability, department participation, pending fee reports, and `HAVING` aggregations.
- **Database View & Stored Procedure**: Includes `vw_EventRegistrationSummary` and `sp_RegisterStudentForEvent` with capacity and duplicate validation.

## Technologies Used
- **T-SQL / SQL Server (SSMS / Azure Data Studio)**
- **Relational Database Modeling (3NF)**

## Folder Structure
```text
Module5-College-Event-Registration-Database/
├── Schema/
│   └── 01_create_tables.sql            # DDL script for tables, constraints & indexes
├── SeedData/
│   └── 02_insert_sample_data.sql       # DML script with realistic sample records
├── Queries/
│   ├── 03_reporting_queries.sql        # Joins, aggregations, subqueries & reports
│   └── 04_views_and_procedures.sql     # Summary view & registration stored procedure
├── .gitignore                          # Standard ignore rules
└── README.md                           # Database setup & execution guide
```

## Setup & Execution Instructions
1. Open **SQL Server Management Studio (SSMS)** or **Azure Data Studio** and connect to your SQL Server instance.
2. Create a new database:
   ```sql
   CREATE DATABASE CollegeEventRegistrationDB;
   GO
   USE CollegeEventRegistrationDB;
   GO
   ```
3. Execute the scripts in numbered order:
   1. Run `Schema/01_create_tables.sql` to build all tables, constraints, and indexes.
   2. Run `SeedData/02_insert_sample_data.sql` to populate sample departments, students, venues, events, registrations, and feedback.
   3. Run `Queries/04_views_and_procedures.sql` to create the view and stored procedure.
   4. Run `Queries/03_reporting_queries.sql` to inspect analytical reports.
