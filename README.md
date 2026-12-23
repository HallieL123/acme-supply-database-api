# ACME Supply Database & REST API

A relational database and read-only REST API developed from my Data Access for Programmers final project at Fox Valley Technical College. The project models customers, sales representatives, departments and year-to-date sales, then exposes selected SQL reports as JSON through Express.js.

## What the project demonstrates

- Relational database design using primary and foreign keys
- Many-to-many customer/representative relationships
- SQL joins, aggregation, grouping, filtering and views
- Database-connected REST API endpoints and JSON responses
- Local configuration through environment variables

## Database design

```mermaid
erDiagram
    Department ||--o{ Representative : contains
    Customer ||--o{ Sales : has
    Representative ||--o{ Sales : handles
    Department {
        varchar DepId PK
        varchar DepName
        date SalesMeetingDate
    }
    Representative {
        int RepId PK
        varchar RepName
        decimal Quota
        varchar DepId FK
    }
    Customer {
        int CustomerId PK
        varchar CustomerName
        varchar Contact
        varchar ContactPhone
    }
    Sales {
        int CustomerId PK, FK
        int RepId PK, FK
        decimal YTDSales
    }
```

The Sales table connects customers and representatives, storing the year-to-date sales value for each pair. Each representative belongs to one department.

## API endpoints

| Method | Route | Description |
| --- | --- | --- |
| GET | `/getCustomers` | Customer directory with contact information |
| GET | `/getCustomerReps` | Customer and assigned representative names |
| GET | `/getCustomerDepartments` | Departments associated with each customer and relationship counts |
| GET | `/getCustomerNames` | Customers whose name contains E followed somewhere by L, using a SQL view |

Illustrative JSON response from the fictional seed data for `/getCustomers` (first record):

```json
[
  {
    "CustomerId": 1,
    "CustomerName": "Evergreen Lodge",
    "Contact": "Jordan",
    "ContactPhone": "555-0101"
  }
]
```

## Run locally

Requirements: MySQL 8, MySQL Workbench (or the MySQL CLI), Node.js and npm.

1. Open and execute `database/schema.sql` in MySQL Workbench against a local development server.
2. Run `database/sample-data.sql` once on the new database. The seed script is not intended to be rerun over existing rows.
3. Optionally run `database/queries.sql` to explore the 10 SQL reports.
4. Create a local MySQL account with SELECT permission on the `acme` database. Do not use an administrator for the API.
5. In a terminal, enter:

   ```sh
   cd api
   npm install
   ```

6. Copy `api/.env.example` to `api/.env` and fill in your own MySQL credentials. Keep this file private.
7. Start the server:

   ```sh
   npm start
   ```

8. Open http://localhost:3000/getCustomers or any of the other routes in a browser. The API is local-only by default.

## Repository layout

- `database/schema.sql` — four tables, keys, and customer-name view
- `database/sample-data.sql` — fictional sample records
- `database/queries.sql` — ten reporting queries
- `api/index.js` — Express and mysql2 REST API
- `api/.env.example` — local configuration template
- `documentation/reconstruction.md` — coursework recovery notes

## Project history

The original coursework covered database design, SQL scripts, query execution, API creation and an extra-credit SQL view endpoint. Since the original school virtual machine was no longer accessible, this portfolio version was reconstructed with AI assistance from saved coursework screenshots and submissions. The schema types, missing source code, configuration and fictional dataset were rebuilt for this version. Original contact details, credentials and instructor assignment documents are intentionally excluded.

The reconstructed JavaScript has been syntax-checked. Live MySQL integration still needs to be verified before describing this version as fully tested.
