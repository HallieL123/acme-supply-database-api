USE acme;

-- Customer contact directory
SELECT CustomerId, CustomerName, Contact, ContactPhone
FROM Customer ORDER BY CustomerId;

-- Customer name pattern matching
SELECT * FROM Customer WHERE CustomerName LIKE '%E%L%';

-- Three highest sales quotas
SELECT RepName, Quota FROM Representative
ORDER BY Quota DESC LIMIT 3;

-- Customer count per representative, including representatives with no sales
SELECT r.RepName, COUNT(DISTINCT s.CustomerId) AS CustomerCount
FROM Representative r LEFT JOIN Sales s ON r.RepId = s.RepId
GROUP BY r.RepId, r.RepName ORDER BY CustomerCount DESC;

-- Three highest YTD sales totals
SELECT r.RepName, SUM(s.YTDSales) AS TotalSales
FROM Representative r JOIN Sales s ON r.RepId = s.RepId
GROUP BY r.RepId, r.RepName ORDER BY TotalSales DESC LIMIT 3;

-- Representative and customer names
SELECT r.RepName, c.CustomerName
FROM Sales s JOIN Representative r ON s.RepId = r.RepId
JOIN Customer c ON s.CustomerId = c.CustomerId
ORDER BY r.RepId, c.CustomerId;

-- Number of representatives in each department
SELECT d.DepName, COUNT(r.RepId) AS EmployeeCount
FROM Department d LEFT JOIN Representative r ON d.DepId = r.DepId
GROUP BY d.DepId, d.DepName;

-- Representatives doing business with multiple customers
SELECT r.RepName FROM Representative r
JOIN Sales s ON r.RepId = s.RepId
GROUP BY r.RepId, r.RepName HAVING COUNT(DISTINCT s.CustomerId) > 1;

-- Representatives who have never made a sale
SELECT r.RepName FROM Representative r LEFT JOIN Sales s ON r.RepId = s.RepId
WHERE s.RepId IS NULL ORDER BY r.RepName ASC;

-- Customer departments and sales relationship counts
SELECT c.CustomerName, d.DepName, COUNT(*) AS SalesCount
FROM Sales s JOIN Customer c ON s.CustomerId = c.CustomerId
JOIN Representative r ON s.RepId = r.RepId
JOIN Department d ON r.DepId = d.DepId
GROUP BY c.CustomerName, d.DepName
ORDER BY c.CustomerName DESC, SalesCount DESC, d.DepName ASC;
