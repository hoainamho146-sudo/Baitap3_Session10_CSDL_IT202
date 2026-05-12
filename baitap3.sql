CREATE DATABASE HospitalReportDB;
USE HospitalReportDB;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2)
);

INSERT INTO Departments
VALUES
(1, 'Noi'),
(2, 'Ngoai');

INSERT INTO Patients
VALUES
(1, 'Minh Thu'),
(2, 'Hong Van'),
(3, 'Cao Cuong');

INSERT INTO Invoices
VALUES
(101, 1, 1, 500.00),
(102, 2, 1, 300.00),
(103, 3, 2, 1000.00);

-- Tạo View báo cáo: Tạo View tên Department_Revenue_View hiển thị: Tên khoa, Tổng số bệnh nhân, Tổng doanh thu.
CREATE VIEW Department_Revenue_View AS
SELECT
    d.Dept_Name,
    COUNT(i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Invoices i
ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;
-- Thực hiện truy vấn SELECT để kiểm tra kết quả tính toán
SELECT * FROM Department_Revenue_View;
-- Giả lập hành vi của kế toán: Dùng lệnh UPDATE để thay đổi doanh thu trực tiếp trên View và xác nhận hệ thống từ chối thao tác.
UPDATE Department_Revenue_View
SET Total_Revenue = 9999
WHERE Dept_Name = 'Noi';