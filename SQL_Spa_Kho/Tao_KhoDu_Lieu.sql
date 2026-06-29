CREATE DATABASE Spa_DataWarehouse;
Use Spa_DataWarehouse



-- ============================================================
-- 1. DIM_Date (Thời gian)
-- ============================================================
CREATE TABLE DIM_Date (
    dateKey INT PRIMARY KEY,
    fullDate DATE NOT NULL,
    year INT NOT NULL,
    quarter INT NOT NULL,
    month INT NOT NULL
);
GO


-- ============================================================
-- 2. DIM_Customer (Khách hàng)
-- ============================================================
CREATE TABLE DIM_Customer (
    customerID INT IDENTITY(1,1) PRIMARY KEY,
    customerCode NVARCHAR(20) UNIQUE,
    firstname NVARCHAR(45),
    lastname NVARCHAR(45),
    fullname NVARCHAR(100),
    phone NVARCHAR(15),
    email NVARCHAR(45),
    address NVARCHAR(200),
    birthday DATE,
    gender NVARCHAR(10),
    firstVisit DATE,
    lastVisit DATE,
    sourceName NVARCHAR(50),
    referrerCode NVARCHAR(20),
    referrerName NVARCHAR(100),
    dataSource NVARCHAR(20)
);
GO

-- ============================================================
-- 3. DIM_Employee (Nhân viên)
-- ============================================================
CREATE TABLE DIM_Employee (
    employeeID INT IDENTITY(1,1) PRIMARY KEY,
    employeeCode NVARCHAR(20) UNIQUE,
    firstname NVARCHAR(45),
    lastname NVARCHAR(45),
    fullname NVARCHAR(100),
    phone NVARCHAR(15),
    email NVARCHAR(45),
    street NVARCHAR(45),
    zipcode NVARCHAR(45),
    city NVARCHAR(45),
    payrate DECIMAL(4,2),
    dataSource NVARCHAR(20)
);
GO
ALTER TABLE DIM_Employee ALTER COLUMN payrate DECIMAL(10,2);

-- ============================================================
-- 4. DIM_Product (Sản phẩm)
-- ============================================================
CREATE TABLE DIM_Product (
    productID INT IDENTITY(1,1) PRIMARY KEY,
    productCode NVARCHAR(20) UNIQUE,
    productname NVARCHAR(128),
    manufacturer NVARCHAR(128),
    categoryID INT,
    categoryName NVARCHAR(128),
    productprice DECIMAL(10,2),
    sellingprice DECIMAL(10,2),
    unit NVARCHAR(20),
    dataSource NVARCHAR(20)
);
GO

-- ============================================================
-- 5. DIM_ProductGroup (Nhóm sản phẩm)
-- ============================================================
CREATE TABLE DIM_ProductGroup (
    productgroupID INT IDENTITY(1,1) PRIMARY KEY,
    groupname NVARCHAR(128),
    groupdescription NVARCHAR(1024)
);
GO

-- ============================================================
-- 6. DIM_Service (Dịch vụ)
-- ============================================================
CREATE TABLE DIM_Service (
    serviceID INT IDENTITY(1,1) PRIMARY KEY,
    servicename NVARCHAR(128),
    serviceprice DECIMAL(10,2),
    serviceduration TIME
);
GO

-- ============================================================
-- 7. DIM_PaymentMethod (Phương thức thanh toán)
-- ============================================================
CREATE TABLE DIM_PaymentMethod (
    paymentMethodID INT IDENTITY(1,1) PRIMARY KEY,
    paymentMethodName NVARCHAR(45) UNIQUE
);
GO
ALTER TABLE DIM_PaymentMethod
DROP CONSTRAINT UQ__DIM_Paym__941B42CD2B272AF5;
GO

-- ============================================================
-- 8. DIM_Source (Nguồn khách hàng)
-- ============================================================
CREATE TABLE DIM_Source (
    sourceID INT IDENTITY(1,1) PRIMARY KEY,
    sourceName NVARCHAR(50) UNIQUE
);
GO

-- ============================================================
-- ============================================================
-- BẢNG FACT
-- ============================================================
-- ============================================================

-- ============================================================
-- 9. FACT_Appointment (Lịch hẹn dịch vụ)
-- ============================================================
CREATE TABLE FACT_Appointment (
    appointmentID INT IDENTITY(1,1) PRIMARY KEY,
    customerID INT NOT NULL,
    employeeID INT NOT NULL,
    serviceID INT NOT NULL,
    dateKey INT NOT NULL,
    starttime DATETIME,
    booktime DATETIME DEFAULT GETDATE(),
    revenue DECIMAL(10,2),
    
    FOREIGN KEY (customerID) REFERENCES DIM_Customer(customerID),
    FOREIGN KEY (employeeID) REFERENCES DIM_Employee(employeeID),
    FOREIGN KEY (serviceID) REFERENCES DIM_Service(serviceID),
    FOREIGN KEY (dateKey) REFERENCES DIM_Date(dateKey)
);
GO

-- ============================================================
-- 10. FACT_Purchase (Mua hàng)
-- ============================================================
CREATE TABLE FACT_Purchase (
    purchaseID INT IDENTITY(1,1) PRIMARY KEY,
    customerID INT NOT NULL,
    productID INT NOT NULL,
    dateKey INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0),
    sellingprice DECIMAL(10,2) NOT NULL,
    revenue DECIMAL(10,2),
    
    FOREIGN KEY (customerID) REFERENCES DIM_Customer(customerID),
    FOREIGN KEY (productID) REFERENCES DIM_Product(productID),
    FOREIGN KEY (dateKey) REFERENCES DIM_Date(dateKey)
);
GO

-- ============================================================
-- 11. FACT_Salary (Lương nhân viên)
-- ============================================================
CREATE TABLE FACT_Salary (
    salaryID INT IDENTITY(1,1) PRIMARY KEY,
    employeeID INT NOT NULL,
    dateKey INT NOT NULL,
    baseSalary DECIMAL(10,2) NOT NULL,
    allowance DECIMAL(10,2) DEFAULT 0,
    hhKTVien DECIMAL(10,2) DEFAULT 0,
    hhTuVan DECIMAL(10,2) DEFAULT 0,
    deduction DECIMAL(10,2) DEFAULT 0,
    bonus DECIMAL(10,2) DEFAULT 0,
    totalIncome DECIMAL(10,2),
    workingDays INT NOT NULL,
    unpaidLeave INT DEFAULT 0,
    paymentDate DATE,
    
    FOREIGN KEY (employeeID) REFERENCES DIM_Employee(employeeID),
    FOREIGN KEY (dateKey) REFERENCES DIM_Date(dateKey)
);
GO

-- ============================================================
-- 12. FACT_Inventory (Tồn kho)
-- ============================================================
CREATE TABLE FACT_Inventory (
    inventoryID INT IDENTITY(1,1) PRIMARY KEY,
    productID INT NOT NULL,
    dateKey INT NOT NULL,
    stockIn INT NOT NULL DEFAULT 0,
    stockOut INT NOT NULL DEFAULT 0,
    stockRemaining INT,
    costPrice DECIMAL(10,2) NOT NULL,
    sellingPrice DECIMAL(10,2) NOT NULL,
    totalCost DECIMAL(12,2),
    totalRevenue DECIMAL(12,2),
    
    FOREIGN KEY (productID) REFERENCES DIM_Product(productID),
    FOREIGN KEY (dateKey) REFERENCES DIM_Date(dateKey)
);
GO

-- ============================================================
-- 13. FACT_Transaction (Thu chi)
-- ============================================================
CREATE TABLE FACT_Transaction (
    transactionID INT IDENTITY(1,1) PRIMARY KEY,
    customerID INT NULL,
    employeeID INT NULL,
    dateKey INT NOT NULL,
    paymentMethodID INT NULL,
    revenue DECIMAL(10,2) DEFAULT 0,
    expense DECIMAL(10,2) DEFAULT 0,
    netAmount DECIMAL(10,2),
    paymentStatus NVARCHAR(45),
    description NVARCHAR(512),
    
    FOREIGN KEY (customerID) REFERENCES DIM_Customer(customerID),
    FOREIGN KEY (employeeID) REFERENCES DIM_Employee(employeeID),
    FOREIGN KEY (dateKey) REFERENCES DIM_Date(dateKey),
    FOREIGN KEY (paymentMethodID) REFERENCES DIM_PaymentMethod(paymentMethodID)
);
GO