# Mern-Linux 🚀

**A MERN Stack Application with Linux, WSL, Docker & Docker Compose**

## 📌 Project Overview

Mern-Linux is a hands-on full-stack project built to practice Linux-based development and containerization. It combines the MERN stack with Docker to create a consistent development and deployment environment.

## 🎯 Problem Statement

Managing frontend, backend, and database services separately can make development and deployment complicated.

This project addresses that problem by using Docker Compose to run multiple services in an organized and consistent environment.

## 🛠️ Tech Stack

- **Frontend:** React.js, Vite
- **Backend:** Node.js, Express.js
- **Database:** MongoDB
- **Containerization:** Docker
- **Orchestration:** Docker Compose
- **Environment:** Linux, WSL 2, Ubuntu
- **CI/CD:** GitHub Actions
- **Monitoring:** Prometheus
- **Infrastructure:** Terraform
- **Version Control:** Git & GitHub

## ⚙️ Key Features

- MERN stack application setup.
- Linux development using WSL 2 and Ubuntu.
- Dockerfiles for containerizing services.
- Docker Compose for managing multiple containers.
- Environment variable configuration.
- Container networking and persistent storage.
- GitHub Actions CI/CD workflow.
- Prometheus monitoring configuration.
- Terraform infrastructure configuration.

## 🏗️ Architecture

```text
          User
           |
           v
     React Frontend
           |
           v
     Express Backend
           |
           v
        MongoDB

    Docker Compose
           |
    ----------------
    |      |       |
 Frontend Backend MongoDB
```

## 🚀 Getting Started

**1. Clone the repository**

```bash
git clone https://github.com/Princekumarsahu-321/Mern-Linux.git

cd Mern-Linux
```

**2. Start Docker containers**

```bash
docker compose up --build
```

**3. Access the application**

| Service | URL |
|---|---|
| Frontend | http://localhost:3000 |
| Backend | http://localhost:5000 |
| Health Check | http://localhost:5000/api/health |

**4. Check running containers**

```bash
docker compose ps
```

**5. View logs**

```bash
docker compose logs -f
```

**6. Stop containers**

```bash
docker compose down
```

## 🧠 Key Technical Decisions

- Used WSL 2 with Ubuntu for Linux-based development.
- Used Docker to ensure consistent application environments.
- Used Docker Compose to manage multiple services.
- Used MongoDB named volumes for persistent database storage.
- Used multi-stage Docker builds to separate frontend building from production serving.
- Used GitHub Actions to automate CI/CD workflows.

## 🔄 Future Improvements

- Complete MongoDB integration using Mongoose.
- Implement CRUD REST APIs.
- Add authentication and authorization.
- Improve API validation and error handling.
- Add Docker health checks.
- Expand automated testing.
- Deploy the application on AWS.
- Implement Kubernetes deployment.
- Improve Prometheus and Grafana monitoring.

## 👨‍💻 Author

**Prince Kumar**

- GitHub: [Princekumarsahu-321](https://github.com/Princekumarsahu-321)
- LinkedIn: [Prince Kumar](https://linkedin.com/in/prince-kumar-2006-dev/)

---

⭐ If you find this project useful, consider giving it a star!

**Mern-Linux: Build, Containerize, Monitor, and Deploy.** 🚀
