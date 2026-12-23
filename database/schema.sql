-- ACME Supply: portfolio reconstruction of the original course database.
-- Run in a new/local MySQL instance. Existing tables are not deleted.
CREATE DATABASE IF NOT EXISTS acme
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE acme;

CREATE TABLE IF NOT EXISTS Department (
    DepId VARCHAR(3) PRIMARY KEY,
    DepName VARCHAR(100) NOT NULL,
    SalesMeetingDate DATE NOT NULL
);
CREATE TABLE IF NOT EXISTS Representative (
    RepId INT PRIMARY KEY,
    RepName VARCHAR(100) NOT NULL,
    Quota DECIMAL(12,2) NOT NULL,
    DepId VARCHAR(3) NOT NULL,
    FOREIGN KEY (DepId) REFERENCES Department(DepId)
);
CREATE TABLE IF NOT EXISTS Customer (
    CustomerId INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Contact VARCHAR(100) NOT NULL,
    ContactPhone VARCHAR(20) NOT NULL
);
CREATE TABLE IF NOT EXISTS Sales (
    CustomerId INT NOT NULL,
    RepId INT NOT NULL,
    YTDSales DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (CustomerId, RepId),
    FOREIGN KEY (CustomerId) REFERENCES Customer(CustomerId),
    FOREIGN KEY (RepId) REFERENCES Representative(RepId)
);
CREATE OR REPLACE VIEW customer_name_view AS
SELECT * FROM Customer
WHERE CustomerName LIKE '%E%L%';
