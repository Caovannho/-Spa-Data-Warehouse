USE Spa_DataWarehouse;
GO

-- Chuyển expense từ âm sang dương
UPDATE FACT_Transaction 
SET expense = ABS(expense) 
WHERE expense < 0;

-- Kiểm tra lại
SELECT 
    SUM(revenue) AS TotalRevenue,
    SUM(expense) AS TotalExpense,
    SUM(revenue) - SUM(expense) AS Profit
FROM FACT_Transaction;

--------------------------------------------

UPDATE DIM_Product 
SET 
    productprice = productprice * 23000,
    sellingprice = sellingprice * 23000
WHERE sellingprice < 1000;  -- Giá trị nhỏ (<1000) là USD



-----------------------------------------------

USE Spa_DataWarehouse;
GO

-- Xóa các dòng không phải dịch vụ
DELETE FROM DIM_Service 
WHERE serviceID >= 16 
   OR servicename IS NULL 
   OR servicename = '-' 
   OR servicename LIKE '-%';


------------------------------------
USE Spa_DataWarehouse;
GO

-- Kiểm tra giá trị hiện tại (45.00, 30.00, 73.00... đang là USD hoặc EUR)
-- Chuyển sang VND với tỷ giá 1 USD = 25,000 VND

UPDATE DIM_Service 
SET serviceprice = serviceprice * 25000
WHERE serviceprice < 1000;  -- Tất cả các dòng đều có giá <1000 (45, 30, 73...)

-- Kiểm tra kết quả
SELECT serviceID, servicename, serviceprice FROM DIM_Service ORDER BY serviceID;



UPDATE a 
SET a.revenue = s.serviceprice
FROM FACT_Appointment a
INNER JOIN DIM_Service s ON a.serviceID = s.serviceID;

-------------FACT_Purchase-------------------------------

UPDATE p 
SET p.sellingprice = pr.sellingprice
FROM FACT_Purchase p
INNER JOIN DIM_Product pr ON p.productID = pr.productID;

UPDATE FACT_Purchase 
SET revenue = quantity * sellingprice;




-------------------------------------
USE Spa_DataWarehouse;
GO

-- ============================================================
-- BƯỚC 1: THÊM DÒNG MẶC ĐỊNH VÀO DIM_Customer
-- ============================================================
SET IDENTITY_INSERT DIM_Customer ON;

INSERT INTO DIM_Customer (customerID, customerCode, fullname, dataSource)
VALUES (-1, 'KH_UNKNOWN', 'Không xác định', 'System');

SET IDENTITY_INSERT DIM_Customer OFF;

-- ============================================================
-- BƯỚC 2: THÊM DÒNG MẶC ĐỊNH VÀO DIM_Employee
-- ============================================================
SET IDENTITY_INSERT DIM_Employee ON;

INSERT INTO DIM_Employee (employeeID, employeeCode, fullname, dataSource)
VALUES (-1, 'NV_UNKNOWN', 'Không xác định', 'System');

SET IDENTITY_INSERT DIM_Employee OFF;

-- ============================================================
-- BƯỚC 3: KIỂM TRA ĐÃ THÊM THÀNH CÔNG CHƯA
-- ============================================================
SELECT customerID, fullname FROM DIM_Customer WHERE customerID = -1;
SELECT employeeID, fullname FROM DIM_Employee WHERE employeeID = -1;

-- ============================================================
-- BƯỚC 4: CẬP NHẬT FACT_Transaction (sẽ không lỗi)
-- ============================================================
UPDATE FACT_Transaction SET customerID = -1 WHERE customerID IS NULL;
UPDATE FACT_Transaction SET employeeID = -1 WHERE employeeID IS NULL;

-- ============================================================
-- BƯỚC 5: KIỂM TRA KẾT QUẢ
-- ============================================================
SELECT COUNT(*) AS StillNullCustomer FROM FACT_Transaction WHERE customerID IS NULL;
SELECT COUNT(*) AS StillNullEmployee FROM FACT_Transaction WHERE employeeID IS NULL;




---------- Up date source nguồn mysql tính lương 
USE Spa_DataWarehouse;
GO

-- Tỷ giá 1 USD = 23,000 VND
DECLARE @ExchangeRate DECIMAL(18,2) = 23000;

-- Thêm lương cho nhân viên MySQL từ payrate
INSERT INTO FACT_Salary (employeeID, dateKey, baseSalary, allowance, hhKTVien, hhTuVan, deduction, bonus, totalIncome, workingDays, unpaidLeave)
SELECT 
    e.employeeID,
    20220301 AS dateKey,
    e.payrate * 8 * 26 * @ExchangeRate AS baseSalary,
    0 AS allowance,
    0 AS hhKTVien,
    0 AS hhTuVan,
    0 AS deduction,
    0 AS bonus,
    e.payrate * 8 * 26 * @ExchangeRate AS totalIncome,
    26 AS workingDays,
    0 AS unpaidLeave
FROM DIM_Employee e
WHERE e.dataSource = 'MySQL'
AND NOT EXISTS (SELECT 1 FROM FACT_Salary s WHERE s.employeeID = e.employeeID AND s.dateKey = 20220301);