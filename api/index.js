// Portfolio reconstruction: original route names and SQL logic,
// with connection settings moved into environment variables.
require('dotenv').config();
const express = require('express');
const mysql = require('mysql2');

const app = express();
const port = Number(process.env.PORT || 3000);
const db = mysql.createPool({
    host: process.env.DB_HOST || 'localhost',
    port: Number(process.env.DB_PORT || 3306),
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME || 'acme'
});

function query(res, sql) {
    db.query(sql, (err, results) => {
        if (err) {
            console.error('Database query failed:', err.code);
            return res.status(500).json({ error: 'Database error' });
        }
        res.json(results);
    });
}

app.get('/getCustomers', (req, res) => {
    query(res, `SELECT CustomerId, CustomerName, Contact, ContactPhone
                FROM Customer ORDER BY CustomerId`);
});

app.get('/getCustomerReps', (req, res) => {
    query(res, `SELECT r.RepName, c.CustomerName
                FROM Sales s
                JOIN Representative r ON s.RepId = r.RepId
                JOIN Customer c ON s.CustomerId = c.CustomerId
                ORDER BY r.RepId, c.CustomerId`);
});

app.get('/getCustomerDepartments', (req, res) => {
    query(res, `SELECT c.CustomerName, d.DepName, COUNT(*) AS SalesCount
                FROM Sales s
                JOIN Customer c ON s.CustomerId = c.CustomerId
                JOIN Representative r ON s.RepId = r.RepId
                JOIN Department d ON r.DepId = d.DepId
                GROUP BY c.CustomerName, d.DepName
                ORDER BY c.CustomerName DESC, SalesCount DESC, d.DepName ASC`);
});

app.get('/getCustomerNames', (req, res) => {
    query(res, 'SELECT * FROM customer_name_view ORDER BY CustomerId');
});

app.listen(port, '127.0.0.1', () => {
    console.log('API running at http://localhost:' + port);
});
