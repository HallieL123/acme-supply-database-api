-- Fictional demo data (not the original assignment dataset).
-- Run once after schema.sql in a fresh acme database.
USE acme;
START TRANSACTION;
INSERT INTO Department (DepId, DepName, SalesMeetingDate) VALUES
('ELC','Electronics','2027-01-15'),
('H&G','Home and Garden','2027-01-20'),
('HSW','Housewares','2027-01-25'),
('SPT','Sporting Goods','2027-01-28');

INSERT INTO Representative (RepId, RepName, Quota, DepId) VALUES
(1,'Alex Morgan',10000,'HSW'),
(2,'Sam Jordan',14000,'H&G'),
(3,'Taylor Brooks',22500,'SPT'),
(4,'Jamie Reed',11000,'SPT'),
(5,'Casey Lane',15000,'HSW'),
(6,'Riley Park',22000,'H&G'),
(7,'Avery Quinn',10000,'ELC'),
(8,'Cameron Ellis',14500,'SPT'),
(9,'Drew Stone',25000,'H&G'),
(10,'Robin Lee',0,'ELC');

INSERT INTO Customer (CustomerId, CustomerName, Contact, ContactPhone) VALUES
(1,'Evergreen Lodge','Jordan','555-0101'),
(2,'Maple Market','Emery','555-0102'),
(3,'Summit Outfitters','Parker','555-0103'),
(4,'Cedar Lantern','Cameron','555-0104'),
(5,'Bluebird Electronics','Dakota','555-0105'),
(6,'Prairie Cafe','Sage','555-0106'),
(7,'Meadow Books','Skyler','555-0107'),
(8,'River Auto','Reese','555-0108'),
(9,'Fern and Lace','Quinn','555-0109'),
(10,'Harbor Supplies','Morgan','555-0110');

INSERT INTO Sales (CustomerId, RepId, YTDSales) VALUES
(1,5,2145),(1,6,3374),(1,8,34344),
(2,2,4246),(2,5,3786),(2,6,4544),(2,7,5674),
(3,5,2797),(4,4,1748),(5,1,4645),(5,7,2575),
(6,9,8532),(7,4,8854),(9,2,2710),(9,7,8357);
COMMIT;
