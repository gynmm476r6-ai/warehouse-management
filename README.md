# Warehouse Management System

## Technologies
- **Backend**: Spring Boot 4.0.6, Java 25, Spring Data JPA, MySQL
- **Frontend**: Vue.js 3, Vue Router, Axios, Bootstrap 5

## Features
- User authentication (login/logout)
- Product management (CRUD)
- Supplier management
- Customer management
- Inventory management

## How to run

### Backend
1. Create MySQL database `warehouse_system`
2. Configure `application.properties` with your database credentials
3. Run `WarehouseBackendCleanApplication.java`
4. Backend runs at `http://localhost:8080`

### Frontend
```bash
cd warehouse-frontend
npm install
npm run dev
\`\`\`

Frontend runs at `http://localhost:5173`

## Default login
- Username: `admin`
- Password: `123456`

## API Endpoints
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/auth/login` | Login |
| GET | `/api/products` | Get all products |
| POST | `/api/products` | Create product |
| DELETE | `/api/products/{id}` | Delete product |
| GET | `/api/suppliers` | Get all suppliers |
| POST | `/api/suppliers` | Create supplier |
| DELETE | `/api/suppliers/{id}` | Delete supplier |
| GET | `/api/customers` | Get all customers |
| POST | `/api/customers` | Create customer |
| DELETE | `/api/customers/{id}` | Delete customer |
| GET | `/api/inventories` | Get all inventories |
| POST | `/api/inventories` | Create inventory |
| DELETE | `/api/inventories/{id}` | Delete inventory |
