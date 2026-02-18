# AI-Powered Anti-Fraud Banking System

[![Terraform](https://img.shields.io/badge/Infrastructure-Terraform-blueviolet)](https://www.terraform.io/)
[![Docker](https://img.shields.io/badge/Containerization-Docker-blue)](https://www.docker.com/)
[![AWS](https://img.shields.io/badge/Cloud-AWS-orange)](https://aws.amazon.com/)

A comprehensive end-to-end banking application featuring high-security transaction processing, real-time fraud detection, and automated credit scoring using Machine Learning.
- **Live Application:** [http://65.1.61.73:3000/]
--**ADMIN USER AND PASSWORD:**[SUBHAM123 ,PASS-8017798434]
## 🏗️ Architecture Overview

The system is designed with a microservices-inspired architecture, orchestrated using Docker Compose and deployed on AWS EC2 instances via Terraform.

```mermaid
graph TD
    User((User)) -->|Port 3000| Frontend[React Frontend]
    Frontend -->|Port 8080| Backend[Spring Boot Backend]
    
    subgraph "Core Services"
        Backend -->|Query/Update| DB[(PostgreSQL)]
        Backend -->|Cache/Health| Redis[(Redis)]
    end
    
    subgraph "ML Models (Independent Nodes)"
        Backend -->|Credit Check| ML1[Loan Approval Model]
        Backend -->|Fraud Check| ML2[Fraud Detection Model]
    end
    
    subgraph "Monitoring"
        Prometheus[Prometheus] -->|Scrapes| Backend
        Watchtower[Watchtower] -->|Updates| Containers[Containers]
    end
```

## 📂 Project Structure

| Component | Description |
| :--- | :--- |
| [`banking-app/`](file:///c:/Users/Downloads/banking-project/banking-app) | Core application: React frontend, Spring Boot backend, and Postgres/Redis stack. |
| [`infra/`](file:///c:/Users/Downloads/banking-project/infra) | Infrastructure as Code (Terraform) scripts for AWS deployment. |
| [`ml-model-1/`](file:///c:/Users/Downloads/banking-project/ml-model-1) | Machine Learning service for automated Loan/Credit scoring. |
| [`ml-model-2/`](file:///c:/Users/Downloads/banking-project/ml-model-2) | Machine Learning service for Real-time Fraud Detection. |
| [`monitoring/`](file:///c:/Users/Downloads/banking-project/monitoring) | Prometheus configuration for system observability. |
| [`scripts/`](file:///c:/Users/Downloads/banking-project/scripts) | Automation scripts for Docker installation and service orchestration. |

## 🚀 Deployment

### 1. Infrastructure Setup (Terraform)
Navigate to the `infra/` directory and initialize Terraform:
```bash
cd infra
terraform init
terraform apply -var="my_public_ip=YOUR_IP/32"
```

### 2. Application Deployment
Run the provided setup scripts on the target EC2 instances:
```bash
# Provision Docker
./scripts/install_docker.sh

# Start Banking Stack
./scripts/start_banking.sh

# Start ML Services
./scripts/start_ml.sh
```

## 🔗 Repository Links

- **Banking Frontend:** [https://github.com/SubbyDutta/smartbank]
- **Banking Backend:** [https://github.com/SubbyDutta/SubbyBankbackend]
- **ML Services (Fraud):** [https://github.com/SubbyDutta/FraudPython]
- **ML Services (Loan):** [https://github.com/SubbyDutta/SubbyPythonLoan]
- **ML Services:** [https://github.com/SubbyDutta/ML-MODELS]


## 3.project overview 
# SecureBank – Production-Grade Digital Banking System

SecureBank is a full-stack digital banking application built to mirror real-world banking systems with a strong focus on security, scalability, automation, and observability.  
This is not a CRUD demo project — it demonstrates how modern backend, DevOps, and ML systems work together in production.

---

## Tech Stack

Frontend
- React (reverse-proxied, only port 3000 exposed)

Backend
- Spring Boot
- Spring Security
- JWT Authentication
- Redis (Caching + Rate Limiting)
- PostgreSQL
- JPA (Pagination on all major tables)
- @Transactional
- Idempotent money transfers
- Audit logging

Machine Learning
- Python-based ML services
- Fraud detection model
- Loan eligibility model

Payments
- Razorpay (wallet top-up)

Cloud & DevOps
- Docker & Docker Compose
- AWS EC2 (3 instances)
- Elastic IPs
- Terraform (Infrastructure as Code)
- CI/CD pipelines
- Watchtower (zero-downtime container updates)
- NGINX reverse proxy
- AWS CloudWatch (logs)

Monitoring
- Prometheus
- Grafana
- Node Exporter

Security
- JWT-based authentication & authorization
- Method-level role-based access (USER / ADMIN)
- AES/GCM/NoPadding encryption for Aadhaar & PAN data
- Internal-only communication between backend and ML services

---

## Features

User Features
- User registration & login
- Bank account creation
- Wallet funding via Razorpay
- Money transfer between accounts
- Atomic debit & credit operations
- ML-based fraud detection on transactions
- Automatic account blocking on fraudulent activity
- Loan application based on:
  - Monthly income
  - Credit score
  - Average transaction balance

Admin Features
- View and manage users
- Edit bank accounts
- Monitor all transactions
- Block / unblock user accounts
- View complete audit logs for all actions
- Secure record update & deletion

---

## Key Engineering Highlights

- Idempotency implemented for money transfers to prevent duplicate transactions
- @Transactional ensures atomic and consistent financial operations
- Redis caching with eviction strategy to reduce database load
- Rate limiting applied to backend endpoints
- Pagination on all major database tables
- Strict method-level security using Spring Security
- Centralized audit logging for traceability
- Zero-downtime deployments using Watchtower
- Infrastructure fully managed using Terraform

---

## Deployment Architecture

EC2 Instance 1 (Core System)
- React frontend
- Spring Boot backend
- Redis
- PostgreSQL
- Prometheus, Grafana, Node Exporter
- Watchtower

EC2 Instance 2
- Fraud detection ML service
- CI/CD + Watchtower enabled

EC2 Instance 3
- Loan eligibility ML service
- CI/CD + Watchtower enabled

Only the frontend port is publicly exposed.  
Backend and ML services are isolated and communicate internally for security.

---

## CI/CD Flow

1. Code push triggers CI pipeline
2. Docker images are built and pushed
3. Watchtower detects new images
4. Containers update automatically on EC2 instances
5. No manual deployment steps required

---

## Project Objective

To design and implement a secure, scalable, and production-ready digital banking system that demonstrates:
- Real-world backend engineering practices
- Secure financial transaction handling
- Distributed ML integration
- Cloud-native deployment
- Monitoring, logging, and automation

