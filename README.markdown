# HealthCareCentral Database

**A Complete SQL Server Healthcare Management System**

![SQL Server](https://img.shields.io/badge/Microsoft_SQL_Server-CC2927?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)
![T-SQL](https://img.shields.io/badge/T--SQL-4479A1?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)
![Healthcare](https://img.shields.io/badge/Healthcare_System-0C9C6B?style=for-the-badge&logoColor=white)

A **fully functional SQL Server database project** designed to manage patients, doctors, appointments, and treatment records in a modern healthcare environment. This project showcases professional database design, referential integrity, transactional safety, and performance monitoring using SQL Server DMVs.

Perfect for learning, interviews, or as a foundation for real healthcare applications.

---

## Table of Contents

- [Overview](#overview)
- [Database Schema](#database-schema)
- [Entity Relationship Diagram (ERD)](#entity-relationship-diagram-erd)
- [Features](#features)
- [Setup Instructions](#setup-instructions)
- [Sample Data](#sample-data)
- [Data Integrity & Monitoring](#data-integrity--monitoring)
- [Safe Transactions](#safe-transactions)
- [Project Structure](#project-structure)
- [License](#license)

---

## Overview

**HealthCareCentral** simulates a real-world hospital/clinic management system with:

- Patient & doctor registration
- Appointment scheduling
- Full treatment history tracking
- Strong referential integrity
- Transactional safety with rollback
- Database health monitoring using DMVs

---

## Database Schema

| Table                | Key Fields                                                                     |
| -------------------- | ------------------------------------------------------------------------------ |
| **Patients**         | `PatientID` (PK), Name, Gender, DOB, Contact, Address                          |
| **Doctors**          | `DoctorID` (PK), Name, Specialization, Email, Contact                          |
| **Appointments**     | `AppointmentID` (PK), `PatientID` (FK), `DoctorID` (FK), Date & Time           |
| **TreatmentHistory** | `TreatmentID` (PK), `PatientID` (FK), `DoctorID` (FK), Diagnosis, Prescription |

All relationships are enforced with **foreign keys** and **ON DELETE/UPDATE constraints**.

---

## Entity Relationship Diagram (ERD)

```mermaid
erDiagram
    Patients ||--o{ Appointments : "books"
    Doctors ||--o{ Appointments : "attends"
    Patients ||--o{ TreatmentHistory : "receives"
    Doctors ||--o{ TreatmentHistory : "provides"

    Patients {
        int PatientID PK
        varchar FirstName
        varchar LastName
        char Gender
        date DateOfBirth
        varchar ContactNumber
        varchar Address
    }

    Doctors {
        int DoctorID PK
        varchar FirstName
        varchar LastName
        varchar Specialization
        varchar ContactNumber
        varchar Email
    }

    Appointments {
        int AppointmentID PK
        int PatientID FK
        int DoctorID FK
        date AppointmentDate
        time AppointmentTime
    }

    TreatmentHistory {
        int TreatmentID PK
        int PatientID FK
        int DoctorID FK
        date TreatmentDate
        varchar Diagnosis
        text Prescription
    }
```

> You can also export this as a beautiful image using [dbdiagram.io](https://dbdiagram.io) or draw.io!

---

## Features

- Clean, normalized schema with proper **primary & foreign keys**
- Realistic sample data (15+ records per table)
- **ACID-compliant transactions** with `TRY...CATCH` and rollback
- Database integrity checks using `DBCC CHECKDB`
- Performance & health monitoring via **SQL Server DMVs**
- Ready-to-run `.sql` scripts

---

## Setup Instructions

1. **Clone the repository**

   ```bash
   git clone https://github.com/yourusername/HealthCareCentral.git
   cd HealthCareCentral
   ```

2. Open **SQL Server Management Studio (SSMS)**

3. Run the main script:

   ```sql
   -- 1. Create the database
   CREATE DATABASE HealthCareCentral;
   GO

   -- 2. Switch context
   USE HealthCareCentral;
   GO

   -- 3. Run all table creation, constraints, and sample data
   -- (Included in HealthCareCentral.sql)
   ```

4. Execute the full script — tables, data, and sample queries will be created instantly.

---

## Sample Data

The database comes pre-loaded with:

- **15 Patients** (diverse ages, genders, locations)
- **15 Doctors** (Cardiology, Neurology, Pediatrics, etc.)
- **15 Appointments** (scheduled across multiple dates)
- **15 Treatment Records** (diagnoses, prescriptions)

Ready for immediate querying and reporting!

---

## Data Integrity & Monitoring

### Integrity Check

```sql
DBCC CHECKDB('HealthCareCentral') WITH DATA_PURITY;
```

### Monitor Active Sessions & Locks

```sql
SELECT * FROM sys.dm_exec_sessions WHERE is_user_process = 1;
SELECT * FROM sys.dm_tran_locks WHERE resource_database_id = DB_ID('HealthCareCentral');
```

---

## Safe Transactions (Example)

```sql
BEGIN TRANSACTION;
BEGIN TRY
    -- Add new patient
    INSERT INTO Patients (PatientID, FirstName, LastName, Gender, DateOfBirth, ContactNumber, Address)
    VALUES (1002, 'Emma', 'Wilson', 'Female', '1988-07-15', '5550192837', '456 Oak Avenue, Springfield');

    -- Book appointment
    INSERT INTO Appointments (AppointmentID, PatientID, DoctorID, AppointmentDate, AppointmentTime)
    VALUES (2002, 1002, 3, '2025-04-10', '10:30:00');

    -- Record treatment
    INSERT INTO TreatmentHistory (TreatmentID, PatientID, DoctorID, TreatmentDate, Diagnosis, Prescription)
    VALUES (3002, 1002, 3, '2025-04-10', 'Annual Checkup', 'Continue multivitamins, increase water intake');

    COMMIT TRANSACTION;
    PRINT 'Patient journey recorded successfully!';
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;
    PRINT 'Error: ' + ERROR_MESSAGE();
    THROW;
END CATCH;
```

---

## Project Structure

```
/HealthCareCentral
├── HealthCareCentral.sql          -- Complete setup script
├── README.md                      -- This file
├── ERD.png (optional)             -- Visual diagram
└── queries/
    ├── Sample_Queries.sql
    └── Monitoring_Queries.sql
```

---

## License

This project is **open source** and released under the **MIT License**.  
Feel free to use, modify, and learn from it!

---

**Built with care using SQL Server & T-SQL**  
A strong portfolio project for SQL developers, backend engineers, and data professionals.
