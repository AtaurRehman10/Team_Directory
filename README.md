# Team Directory Application
A full-stack "Team Directory" application with a ColdFusion REST API backend and  React frontend.

## Project Overview

This application displays a searchable employee directory. The backend is built with Adobe ColdFusion serving a RESTful API, and the frontend is a React application built with Vite.

### Features

- RESTful API with JSON responses
- SQLite database for data storage
- CORS headers for cross-origin requests
- Security with `<cfqueryparam>` (SQL injection prevention)
- React frontend with hooks (`useState`, `useEffect`)
- Real-time search filtering by name or role
- Responsive design for all screen sizes

---

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/rest/api/employees` | Get all employees |
| GET | `/rest/api/employees/{id}` | Get employee by ID |
| GET | `/rest/api/employees/search?q=term` | Search employees |
