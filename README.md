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
- user id
- email
- password

## Screens
- Login
- List Invoices
- Invoice Detail
- Create Invoice

## API Endpoints
- Login
- List Invoices
- Invoice Detail
- Create Invoice
- Delete Invoice

## Deployment Diagram
```mermaid
flowchart LR
    subgraph Docker [Docker]
    Frontend -- Call API --> Backend
    end

    Backend -- Connect --> MariaDB([MariaDB])

    subgraph GitLab [GitLab]
    TestFrontend[Run Frontend Tests] --> BuildFrontend[Build Frontend]

    TestBackend[Run Backend Tests] --> BuildBackend[Build Backend]
    end

    BuildFrontend -- Move image --> Frontend
    BuildBackend -- Move image --> Backend
```

## Project Structure
```
- backend
  - bin: Program entry point
  - dockerfiles: Dockerfiles for building and testing
  - lib
    - data: Data models
    - endpoints: API endpoints
    - middlewares: Request handling middlewares
    - services: Business logic
  - migrations: Database migrations
  - scripts: Utility scripts
  - test: Unit tests
- database
  - scripts: Database scripts
- frontend
  - dockerfiles: Dockerfiles for building and testing
  - lib
    - data: Data models
    - screens: Site pages
    - services: Business logic
  - test: Unit tests
- gitlab: Code storage and CI/CD pipeline
```

### Backend
```mermaid
flowchart LR
    server[bin/server.dart]
    api[lib/endpoints/api.dart]
    error_handler[lib/middlewares/error_handler.dart]
    database[lib/services/database.dart]
    base_response[lib/data/base_response.dart]
    json_exception[lib/data/json_exception.dart]
    auth_endpoint[lib/endpoints/auth.dart]
    invoice_endpoint[lib/endpoints/invoice.dart]
    auth_data[lib/data/auth.dart]
    invoice_data[lib/data/invoice.dart]

    server --> error_handler
    server --> api
    server --> database
    error_handler --> base_response
    error_handler --> json_exception
    api --> auth_endpoint
    api --> invoice_endpoint
    auth_endpoint --> database
    auth_endpoint --> auth_data
    invoice_endpoint --> database
    invoice_endpoint --> invoice_data
```

## Setup

See [SETUP.md](SETUP.md).
