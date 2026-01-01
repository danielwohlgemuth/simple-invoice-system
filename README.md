# Simple Invoice System

## Components
- Frontend: Flutter
- Backend: Dart + shell
- Database: MariaDB

## Tables
Invoice
- invoice id
- company name
- company number
- date
- total

Invoice Line Item
- invoice line item id
- invoice id
- product
- price

User
- id
- email
- password

## Screens
- Login
- List Invoices
- Create Invoice

## API Endpoints
- Login
- List Invoices
- Create Invoice
- Delete Invoice

## Deployment Diagram
```mermaid
flowchart LR
    subgraph Docker [Docker]
    Frontend -- Call API --> Backend
    end

    Backend -- Connect to --> MariaDB([MariaDB])

    subgraph GitLab [GitLab]
    BuildFrontend[Build Frontend] --> TestFrontend[Run Tests]

    BuildBackend[Build Backend] --> TestBackend[Run Tests]
    end

    TestFrontend -- Move image --> Frontend
    TestBackend -- Move image --> Backend
```

## Setup

See [SETUP.md](SETUP.md).
