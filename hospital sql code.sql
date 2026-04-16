Create database HOSPITALDB;
USE HOSPITALDB;


CREATE TABLE Patients (
    Pat_ID INT IDENTITY(1,1) PRIMARY KEY,
    F_Name NVARCHAR(50) NOT NULL,
    L_Name NVARCHAR(50) NOT NULL,
    DOB DATE,
    Gender NVARCHAR(10) CHECK (Gender IN ('Male','Female')),
    Phone NVARCHAR(15),
    Email NVARCHAR(100),
    Address NVARCHAR(200),
    B_Type NVARCHAR(3) CHECK (B_Type IN ('A+','A-','B+','B-','AB+','AB-','O+','O-')),
    Eme_Con_Phone NVARCHAR(15)
);

CREATE TABLE Doctors (
    Doc_ID INT IDENTITY(1,1) PRIMARY KEY,
    F_Name NVARCHAR(50) NOT NULL,
    L_Name NVARCHAR(50) NOT NULL,
    Specialization NVARCHAR(100),
    Phone NVARCHAR(15),
    Email NVARCHAR(100),
    Aprt_ID INT,
    Hire_Date DATE,
    Status NVARCHAR(10) DEFAULT 'Active' CHECK (Status IN ('Active','Inactive','On Leave'))
);

CREATE TABLE Departments (
    Dept_ID INT IDENTITY(1,1) PRIMARY KEY,
    Dept_Name NVARCHAR(100) NOT NULL,
    Dept_Desc NVARCHAR(200),
    Head_Doc_ID INT NULL,
    FOREIGN KEY (Head_Doc_ID) REFERENCES Doctors(Doc_ID)
);

CREATE TABLE Staff (
    Staff_ID INT IDENTITY(1,1) PRIMARY KEY,
    F_Name NVARCHAR(50) NOT NULL,
    L_Name NVARCHAR(50) NOT NULL,
    Role NVARCHAR(50) CHECK (Role IN ('Nurse', 'Receptionist', 'Administrator', 'Lab Technician', 'Pharmacist')),
    Phone NVARCHAR(15),
    Email NVARCHAR(100),
    Dept_ID INT,
    Hire_Date DATE,
    Status NVARCHAR(10) DEFAULT 'Active' CHECK (Status IN ('Active','Inactive')),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

CREATE TABLE Rooms (
    Room_ID INT IDENTITY(1,1) PRIMARY KEY,
    Room_No NVARCHAR(10) NOT NULL,
    Room_Type NVARCHAR(50) CHECK (Room_Type IN ('General','Ward','Private Room','ICU','Operational Theater','Emergency')),
    Status NVARCHAR(50) CHECK (Status IN ('Available','Occupied','Under Maintenance')),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

CREATE TABLE Admissions (
    Admis_ID INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Room_ID INT NOT NULL,
    Admission_Date DATE NOT NULL,
    Discharge_Date DATE,
    Reason NVARCHAR(200),
    Status NVARCHAR(20) DEFAULT 'Admitted' CHECK (Status IN ('Admitted','Discharged')),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Pat_ID),
    FOREIGN KEY (Room_ID) REFERENCES Rooms(Room_ID)
);

CREATE TABLE Appointments (
    Appoin_ID INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Doc_ID INT NOT NULL,
    Apoint_Date DATE NOT NULL,
    Apoint_Time TIME NOT NULL,
    Status NVARCHAR(20) DEFAULT 'Scheduled' CHECK (Status IN ('Scheduled','Completed','Canceled','No Show')),
    Reason NVARCHAR(200),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Pat_ID),
    FOREIGN KEY (Doc_ID) REFERENCES Doctors(Doc_ID)
);

CREATE TABLE MedicalRecords (
    Record_ID INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Doc_ID INT NOT NULL,
    Visit_Date DATE NOT NULL,
    Diagnosis NVARCHAR(200),
    Symptoms NVARCHAR(200),
    Treatment_Plan NVARCHAR(200),
    Prescription NVARCHAR(200),
    Notes NVARCHAR(200),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Pat_ID),
    FOREIGN KEY (Doc_ID) REFERENCES Doctors(Doc_ID)
);

CREATE TABLE Billing (
    Bill_ID INT IDENTITY(1,1) PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Admission_ID INT NULL,
    Bill_Date DATE NOT NULL,
    Total_Amount DECIMAL(10,2),
    Paid_Amount DECIMAL(10,2),
    Payment_Method NVARCHAR(20) CHECK (Payment_Method IN ('Cash','Card','Insurance')),
    Status NVARCHAR(20) DEFAULT 'Unpaid' CHECK (Status IN ('Paid','Unpaid','Partially Paid')),
    Notes NVARCHAR(200),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Pat_ID),
    FOREIGN KEY (Admission_ID) REFERENCES Admissions(Admis_ID)
);



INSERT INTO Patients (F_Name, L_Name, DOB, Gender, Phone, Email, Address, B_Type, Eme_Con_Phone) VALUES
('Hassan','Ali','1990-05-15','Male','612345678','hassan@gmail.com','Hargeisa','A+','612111222'),
('Amina','Omar','1995-09-20','Female','614567890','amina@gmail.com','Berbera','B-','614222333'),
('Yusuf','Abdi','1988-01-10','Male','615789012','yusuf@gmail.com','Burao','O+','615333444'),
('Fadumo','Ismail','2000-03-25','Female','616890123','fadumo@gmail.com','Borama','AB+','616444555'),
('Mohamed','Hussein','1985-07-05','Male','617901234','mohamed@gmail.com','Hargeisa','A-','617555666');

INSERT INTO Doctors (F_Name, L_Name, Specialization, Phone, Email, Aprt_ID, Hire_Date, Status) VALUES
('Abdirahman','Farah','Cardiology','611222333','abdi.farah@hospital.com',1,'2020-01-10','Active'),
('Khadra','Mohamoud','Neurology','611333444','khadra@hospital.com',2,'2019-05-15','On Leave'),
('Saeed','Ali','Orthopedics','611444555','saeed@hospital.com',3,'2021-03-20','Active'),
('Fatima','Yasin','Pediatrics','611555666','fatima@hospital.com',4,'2022-09-01','Inactive'),
('Jama','Ahmed','Dermatology','611666777','jama@hospital.com',5,'2020-11-30','Active');

INSERT INTO Departments (Dept_Name, Dept_Desc, Head_Doc_ID) VALUES
('Cardiology','Heart-related treatments',1),
('Neurology','Brain and nerves department',2),
('Orthopedics','Bone and muscle treatment',3),
('Pediatrics','Children health care',4),
('Dermatology','Skin care and treatment',5);

INSERT INTO Staff (F_Name, L_Name, Role, Phone, Email, Dept_ID, Hire_Date, Status) VALUES
('Halima','Abdi','Nurse','618123456','halima@hospital.com',1,'2021-01-01','Active'),
('Omar','Ibrahim','Receptionist','618234567','omar@hospital.com',2,'2020-06-12','Active'),
('Nasra','Hassan','Administrator','618345678','nasra@hospital.com',3,'2019-08-10','Inactive'),
('Abdi','Mohamed','Lab Technician','618456789','abdi@hospital.com',4,'2022-02-15','Active'),
('Layla','Ali','Pharmacist','618567890','layla@hospital.com',5,'2023-04-05','Active');

INSERT INTO Rooms (Room_No, Room_Type, Status, Dept_ID) VALUES
('101','General','Available',1),
('102','Ward','Occupied',2),
('201','Private Room','Available',3),
('301','ICU','Under Maintenance',4),
('401','Operational Theater','Available',5);

INSERT INTO Appointments (Patient_ID, Doc_ID, Apoint_Date, Apoint_Time, Status, Reason) VALUES
(1,1,'2025-10-25','09:30:00','Scheduled','Chest pain checkup');

INSERT INTO MedicalRecords (Patient_ID, Doc_ID, Visit_Date, Diagnosis, Symptoms, Treatment_Plan, Prescription, Notes) VALUES
(1,1,'2025-10-25','Hypertension','Headache, fatigue','Lifestyle changes','Atenolol 50mg','Follow-up in 2 weeks');


INSERT INTO Admissions (Patient_ID, Room_ID, Admission_Date, Discharge_Date, Reason, Status) VALUES
(1,1,'2025-10-25','2025-10-27','Observation','Discharged');

INSERT INTO Billing (Patient_ID, Admission_ID, Bill_Date, Total_Amount, Paid_Amount, Payment_Method, Status, Notes) VALUES
(1,1,'2025-10-27',250.00,250.00,'Cash','Paid','Observation stay');