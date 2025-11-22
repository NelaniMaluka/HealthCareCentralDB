CREATE DATABASE HealthCareCentral;
GO

USE HealthCareCentral;
GO

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Gender NVARCHAR(10),
    DateOfBirth DATE NOT NULL,
    ContactNumber NVARCHAR(15),
    Address NVARCHAR(200)
);

CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Gender NVARCHAR(10),
    Specialization NVARCHAR(100) NOT NULL,
    ContactNumber NVARCHAR(15),
    Email NVARCHAR(100)
);

CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY IDENTITY(1,1),
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    AppointmentDate DATE NOT NULL,
    AppointmentTime TIME NOT NULL,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

CREATE TABLE TreatmentHistory (
    TreatmentID INT PRIMARY KEY IDENTITY(1,1),
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    TreatmentDate DATE NOT NULL,
    Diagnosis NVARCHAR(200),
    Prescription NVARCHAR(200),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);
GO


INSERT INTO Patients (FirstName, LastName, Gender, DateOfBirth, ContactNumber, Address)
VALUES 
('John', 'Doe', 'M', '1980-05-15', '1234567890', '123 Main St'),
('Jane', 'Smith', 'F', '1992-07-23', '2345678901', '456 Elm St'),
('Michael', 'Johnson', 'M', '1985-03-30', '3456789012', '789 Oak St'),
('Emily', 'Davis', 'F', '1990-11-12', '4567890123', '321 Pine St'),
('David', 'Wilson', 'M', '1978-01-10', '5678901234', '654 Maple St'),
('Sarah', 'Miller', 'F', '1989-06-05', '6789012345', '987 Birch St'),
('James', 'Anderson', 'M', '1975-08-19', '7890123456', '159 Cedar St'),
('Anna', 'Thomas', 'F', '1982-04-14', '8901234567', '753 Spruce St'),
('Robert', 'Taylor', 'M', '1995-09-22', '9012345678', '852 Fir St'),
('Laura', 'Moore', 'F', '1990-12-03', '0123456789', '951 Walnut St'),
('Daniel', 'Jackson', 'M', '1987-02-17', '2345678901', '951 Cypress St'),
('Karen', 'White', 'F', '1985-05-09', '3456789012', '123 Poplar St'),
('Matthew', 'Harris', 'M', '1988-07-25', '4567890123', '654 Ash St'),
('Olivia', 'Martin', 'F', '1992-10-13', '5678901234', '321 Willow St'),
('Steven', 'Lee', 'M', '1993-11-21', '6789012345', '789 Palm St');

INSERT INTO Doctors (FirstName, LastName, Gender, Specialization, ContactNumber, Email)
VALUES 
('Alice', 'Walker', 'F', 'Cardiology', '1234567890', 'alice.walker@hospital.com'),
('Bob', 'Green', 'M', 'Orthopedics', '2345678901', 'bob.green@hospital.com'),
('Charlie', 'Brown', 'M', 'Pediatrics', '3456789012', 'charlie.brown@hospital.com'),
('Diana', 'White', 'F', 'Dermatology', '4567890123', 'diana.white@hospital.com'),
('Ethan', 'Black', 'M', 'Neurology', '5678901234', 'ethan.black@hospital.com'),
('Fiona', 'Blue', 'F', 'Gynecology', '6789012345', 'fiona.blue@hospital.com'),
('George', 'Red', 'M', 'Urology', '7890123456', 'george.red@hospital.com'),
('Hannah', 'Yellow', 'F', 'Ophthalmology', '8901234567', 'hannah.yellow@hospital.com'),
('Ivan', 'Gray', 'M', 'Gastroenterology', '9012345678', 'ivan.gray@hospital.com'),
('Jill', 'Pink', 'F', 'Oncology', '0123456789', 'jill.pink@hospital.com'),
('Kevin', 'Orange', 'M', 'Psychiatry', '2345678901', 'kevin.orange@hospital.com'),
('Lily', 'Purple', 'F', 'Endocrinology', '3456789012', 'lily.purple@hospital.com'),
('Mike', 'White', 'M', 'General Surgery', '4567890123', 'mike.white@hospital.com'),
('Nina', 'Green', 'F', 'Pulmonology', '5678901234', 'nina.green@hospital.com'),
('Oscar', 'Black', 'M', 'Rheumatology', '6789012345', 'oscar.black@hospital.com');

INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, AppointmentTime)
VALUES 
(1, 3, '2024-09-01', '09:00:00'),
(2, 5, '2024-09-01', '10:00:00'),
(3, 1, '2024-09-01', '11:00:00'),
(4, 7, '2024-09-02', '09:30:00'),
(5, 9, '2024-09-02', '10:30:00'),
(6, 4, '2024-09-02', '11:30:00'),
(7, 2, '2024-09-03', '09:00:00'),
(8, 6, '2024-09-03', '10:00:00'),
(9, 8, '2024-09-03', '11:00:00'),
(10, 10, '2024-09-04', '09:30:00'),
(11, 12, '2024-09-04', '10:30:00'),
(12, 15, '2024-09-04', '11:30:00'),
(13, 13, '2024-09-05', '09:00:00'),
(14, 14, '2024-09-05', '10:00:00'),
(15, 11, '2024-09-05', '11:00:00');

INSERT INTO TreatmentHistory (PatientID, DoctorID, TreatmentDate, Diagnosis, Prescription)
VALUES 
(1, 3, '2024-09-01', 'Flu', 'Rest, Hydration, Paracetamol'),
(2, 5, '2024-09-01', 'Sprained Ankle', 'Rest, Ice, Compression, Elevation'),
(3, 1, '2024-09-01', 'Hypertension', 'Lisinopril, Dietary Changes'),
(4, 7, '2024-09-02', 'Skin Rash', 'Topical Steroid, Antihistamine'),
(5, 9, '2024-09-02', 'Migraine', 'Sumatriptan, Rest'),
(6, 4, '2024-09-02', 'Diabetes Type 2', 'Metformin, Dietary Changes'),
(7, 2, '2024-09-03', 'Back Pain', 'Physical Therapy, NSAIDs'),
(8, 6, '2024-09-03', 'Eye Infection', 'Antibiotic Eye Drops'),
(9, 8, '2024-09-03', 'Acid Reflux', 'Omeprazole, Dietary Changes'),
(10, 10, '2024-09-04', 'Breast Lump', 'Biopsy, Follow-up Appointment'),
(11, 12, '2024-09-04', 'Anxiety', 'Cognitive Behavioral Therapy, SSRI'),
(12, 15, '2024-09-04', 'Joint Pain', 'NSAIDs, Physical Therapy'),
(13, 13, '2024-09-05', 'Appendicitis', 'Appendectomy'),
(14, 14, '2024-09-05', 'Asthma', 'Inhaler, Avoid Triggers'),
(15, 11, '2024-09-05', 'Depression', 'SSRI, Therapy');
GO

/*Data Integrity and Monitoring*/
-- a. DBCC CHECKDB
DBCC CHECKDB('HealthCareCentral') WITH DATA_PURITY;

-- c. 
SELECT
    session_id,
    login_name,
    status,
    host_name,
    program_name,
    client_interface_name,
    login_time,
    last_request_start_time,
    last_request_end_time
FROM sys.dm_exec_sessions
WHERE status = 'running';

SELECT
    es.session_id,
    es.login_name,
    er.status,
    er.command,
    er.cpu_time,
    er.total_elapsed_time,
    er.reads,
    er.writes,
    er.logical_reads,
    st.text AS sql_text,
    qp.query_plan
FROM sys.dm_exec_requests er
JOIN sys.dm_exec_sessions es
    ON er.session_id = es.session_id
CROSS APPLY sys.dm_exec_sql_text(er.sql_handle) st
CROSS APPLY sys.dm_exec_query_plan(er.plan_handle) qp
WHERE er.status = 'running';

SELECT
    wait_type,
    wait_time_ms / 1000.0 AS wait_time_sec,
    waiting_tasks_count,
    max_wait_time_ms / 1000.0 AS max_wait_time_sec,
    signal_wait_time_ms / 1000.0 AS signal_wait_time_sec
FROM sys.dm_os_wait_stats
WHERE wait_type NOT IN (
    'SLEEP_TASK', 'BROKER_TASK_STOP', 'BROKER_TO_FLUSH', 
    'SQLTRACE_BUFFER_FLUSH', 'XE_TIMER_EVENT', 'BROKER_EVENTHANDLER',
    'BROKER_RECEIVE_WAITFOR', 'ONDEMAND_TASK_QUEUE', 'BROKER_TRANSMITTER',
    'CHECKPOINT_QUEUE', 'REQUEST_FOR_DEADLOCK_SEARCH', 'XE_DISPATCHER_WAIT',
    'BROKER_TASK_STOP', 'CLR_AUTO_EVENT', 'CLR_MANUAL_EVENT', 
    'LAZYWRITER_SLEEP', 'LOGMGR_QUEUE', 'WAITFOR', 'LOGMGR_RESERVE_APPEND',
    'SLEEP_SYSTEMTASK', 'SLEEP_BPOOL_FLUSH', 'SQLTRACE_INCREMENTAL_FLUSH_SLEEP',
    'BROKER_REGISTERALLENDPOINTS', 'DISPATCHER_QUEUE_SEMAPHORE', 'FT_IFTS_SCHEDULER_IDLE_WAIT',
    'XE_DISPATCHER_JOIN', 'WAIT_XTP_RECOVERY', 'WAIT_XTP_HOST_WAIT',
    'HADR_FILESTREAM_IOMGR_IOCOMPLETION', 'SP_SERVER_DIAGNOSTICS_SLEEP'
)
ORDER BY wait_time_sec DESC;


/*Transactions and DMVs*/
-- a.
BEGIN TRANSACTION;

BEGIN TRY
    -- 1. Insert a new patient record with a manually specified PatientId
    INSERT INTO Patients (PatientId, FirstName, LastName, Gender, DateOfBirth, ContactNumber, Address)
    VALUES (1002, 'John', 'Doe', 'Male', '1990-01-01', '1234567890', '123 Main St, City, State, ZIP');

    -- 2. Schedule an appointment for the new patient with a manually specified AppointmentId
    INSERT INTO Appointments (AppointmentId, PatientId, DoctorId, AppointmentDate, AppointmentTime)
    VALUES (2002, 1001, 1, '2024-09-06', '09:00:00');

    -- 3. Add a treatment entry for the patient with a manually specified TreatmentID
    INSERT INTO TreatmentHistory (TreatmentID, PatientId, DoctorId, TreatmentDate, Diagnosis, Prescription)
    VALUES (3002, 1001, 1, '2024-09-06', 'Routine Checkup', 'Regular Exercise, Balanced Diet');

    -- If everything is successful, commit the transaction
    COMMIT;
END TRY
BEGIN CATCH
    -- If there is an error, roll back the transaction
    ROLLBACK;
    -- Display the error message
    THROW;
END CATCH;

-- b. 
-- monitor active transactions
SELECT
    transaction_id,
    name AS transaction_name,
    transaction_begin_time,
    transaction_state,
    transaction_status
FROM sys.dm_tran_active_transactions;

-- monitor transaction locks
SELECT
    tl.resource_type,
    tl.resource_database_id,
    tl.resource_associated_entity_id AS resource_id,
    tl.request_mode,
    tl.request_status,
    tl.request_session_id,
    es.login_name,
    es.host_name,
    es.program_name
FROM sys.dm_tran_locks tl
JOIN sys.dm_exec_sessions es
    ON tl.request_session_id = es.session_id
WHERE tl.request_session_id = @@SPID;

/*No_INFOMSGS and Submission*/
-- a.
DBCC CHECKDB ('HealthCareCentral') WITH NO_INFOMSGS;


