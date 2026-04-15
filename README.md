# Project Management API

This is a Ruby on Rails API-only application for managing projects and tasks with JWT authentication and role-based authorization.

---

# Tech Stack

- Ruby on Rails (API mode)
- Devise
- devise-jwt
- Pundit
- SQLite (development)
- Kaminari (pagination)

---

# Authentication

JWT-based authentication using Devise and devise-jwt.

---

## Login API

Endpoint:
POST /login

Request Body:
{
  "user": {
    "email": "manager@test.com",
    "password": "password"
  }
}

---

## Logout API

Endpoint:
DELETE /logout

Headers:
Authorization: Bearer <JWT_TOKEN>

---

# Authorization

Roles:
- Admin → Full access
- Manager → Own projects and tasks
- Employee → Assigned tasks only

---

# API Endpoints

---

## Projects

GET /projects

Headers:
Authorization: Bearer <JWT_TOKEN>

---

## Tasks

### Create Task

POST /tasks

Headers:
Authorization: Bearer <JWT_TOKEN>

Request Body:
{
  "task": {
    "title": "Task Name",
    "project_id": 1,
    "assignee_id": 2,
    "status": "pending",
    "priority": "high"
  }
}

---

### Get Tasks

GET /tasks

Filters:
- /tasks?status=pending
- /tasks?assignee_id=2
- /tasks?project_id=1

Pagination:
- /tasks?page=1
- /projects?page=1

---

# Database Structure

Users:
- name
- email
- password
- role

Projects:
- name
- description
- status
- manager_id

Tasks:
- title
- status
- priority
- due_date
- project_id
- assignee_id

---

# Setup Instructions

bundle install
rails db:create
rails db:migrate
rails db:seed
rails server

---

# Notes

- JWT is used for authentication
- All endpoints require Authorization header except login
- Role-based access is enforced using Pundit
