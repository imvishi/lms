# 🎓 Learning Management System (LMS)

A robust and scalable Learning Management System built using the **Sequent** framework, following **Command Query Responsibility Segregation (CQRS)** and **Event Sourcing** principles.

---

### ✨ Features

* **User Management:** **CRUD** operations for managing user accounts.
* **Course Management:** **CRUD** operations for creating, reading, updating, and deleting courses.
* **Lesson Management:** **CRUD** operations for organizing lessons within courses.
* **Course Enrollment & Progress:** Endpoints to enroll and mark lessons as completed.
* **User Statistics:** Endpoint to retrieve a user's **learning statistics**.

---

### 🛠️ Technology Stack

* **Framework:** **Sequent** (CQRS/Event Sourcing)
* **Containerization:** **Docker**
* **Language:** Ruby
* **Database:** PostgreSQL

---

### 🚀 Getting Started (Using Docker)

The easiest way to start the project is by using the provided **`docker-compose.yml`** file, which will set up the necessary services (application, database, etc.).

1.  **Clone the repository:**
    ```bash
    git clone git@github.com:imvishi/lms.git
    cd lms
    ```
2.  **Create a Shared Network:**
    This network allows the LMS and the Recommendation service to communicate easily.
    ```bash
    docker network create lms_shared_network
    ```
3.  **Build and Run the Containers:**
    This command will build your application images (if they don't exist) and start all services defined in `docker-compose.yml`.
    ```bash
    docker compose up --build
    ```
4.  **Access the Application:**
    The application should now be running at `http://localhost:3000`.

---

### 💡 Key Endpoints

| HTTP Method | Path | Description |
| :--- | :--- | :--- |
| `POST` | `/users` | Create a new user. |
| `POST` | `/courses` | Create a new course. |
| `POST` | `/courses/{course_id}/lessons` | Create a lesson. |
| `POST` | `/courses/{course_id}/enroll` | Enroll a user into a course. |
| `POST` | `/lessons/{lesson_id}/complete` | Mark a lesson as completed. |
| `GET` | `/users/{user_id}/stats` | Get user's learning statistics. |

---

### 🧪 API Testing

You can test all the LMS endpoints using the Postman Collection provided below.

| Tool | Action |
| :--- | :--- |
| **Postman Collection** | [[Collection](https://vshlvrm232-3177930.postman.co/workspace/Vishal-Verma's-Workspace~b22853e7-12dc-4374-80ad-0d29f66eceb3/collection/47658266-5a23e2b1-a8af-46cc-b6f8-6fe576d24663?action=share&creator=47658266)] |
