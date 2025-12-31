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
    BuildFrontend[Build] --> TestFrontend[Run Tests]
    TestFrontend --> PublishFrontend[Publish Docker Image]

    BuildBackend[Build] --> TestBackend[Run Tests]
    TestBackend --> PublishBackend[Publish Docker Image]
    end

    PublishFrontend -- Move image --> Frontend
    PublishBackend -- Move image --> Backend
```

## Setup

See [SETUP.md](SETUP.md).
