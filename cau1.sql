create database cau1;
use cau1;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);

-- chèn một số dữ liệu
INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

create view Reception_Patient_View 
as
	select Patient_ID, Full_Name, Age, Room_Number
	from patients;

create or replace view Reception_Patient_View 
as
	select Patient_ID, Full_Name, Age, Room_Number
	from patients
	where Age>0
	with check option;

select * from Reception_Patient_View;

UPDATE Reception_Patient_View
SET Age = 15
WHERE Patient_ID = 1;

UPDATE Reception_Patient_View
SET Age = -5
WHERE Patient_ID = 1;
