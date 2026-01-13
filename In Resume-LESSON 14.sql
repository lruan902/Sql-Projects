CREATE DATABASE IF NOT EXISTS Patient_Diagnosis;

CREATE TABLE IF NOT EXISTS Patient_Diagnosis.PatientData(
P_DATE DATE,
Pid VARCHAR(10),
P_Name VARCHAR(10),
Age VARCHAR(2),
Weight VARCHAR(2),
Gender VARCHAR(10),
Location VARCHAR(20),
Phone_No VARCHAR(20),
Disease VARCHAR(20),
Doctor_Name VARCHAR(20),
Doctor_ID VARCHAR(2)
);

INSERT INTO Patient_Diagnosis.PatientData VALUES
("2019-6-15","AP2021","Sarath","67","76","Male","Chennai","5462829","Cardiac","Mohan","21"),
("2019-2-13","AP2022","John","62","80","Male","Banglore","1234731","Cancer","Suraj","22"),
("2018-1-8","AP2023","Henry","43","65","Male","Kerala","9028320","Liver","Mehta","23"),
("2020-2-4","AP2024","Carl","56","72","Female","Mumbai","9293829","Asthma","Karthik","24"),
("2017-9-15","AP2025","Shikar","55","71","Male","Delhi","7821281","Cardiac","Mohan","21"),
("2018-7-22","AP2026","Piysuh","47","59","Male","Haryana","8912819","Cancer","Suraj","22"),
("2017-3-25","AP2027","Stephen","69","55","Male","Gujarat","8888211","Liver","Mehta","23"),
("2019-4-22","AP2028","Aaron","75","53","Male","Banglore","9012192","Asthma","Karthik","24");

SELECT COUNT(P_Name) AS Total_Patients
FROM Patient_Diagnosis.PatientData;

SELECT Pid,P_Name,NOW() AS current_datetime
FROM Patient_Diagnosis.PatientData;

SELECT P_Name,UPPER(P_Name) AS Upper_New_Name
FROM Patient_Diagnosis.PatientData;

SELECT P_NAME,LENGTH(P_NAME) AS TOTAL_Char
FROM Patient_Diagnosis.PatientData;

SELECT CONCAT (P_Name,Doctor_Name) AS New_Column
FROM Patient_Diagnosis.PatientData;

SELECT Doctor_Name,COUNT(*) AS Duplicate
FROM Patient_Diagnosis.PatientData
GROUP BY Doctor_Name;

SELECT EXTRACT(YEAR FROM P_DATE) AS year
FROM Patient_Diagnosis.PatientData;

SELECT * FROM Patient_Diagnosis.PatientData;

DESCRIBE Patient_Diagnosis.PatientData;