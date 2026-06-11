# Immutable Nginx Web Server Containerization and Health Monitoring

## 1. System Overview
This repository contains the production-grade deployment manifests for an immutable, containerized Nginx web infrastructure. The system is engineered leveraging a microservices architectural model to isolate web server runtime execution and guarantee stable asset rendering through containerization. 

The primary objective is to eliminate configuration drift and ensure identical environmental behavior across different execution environments.

## 2. Core Technical Architecture
The infrastructure is defined entirely as code and managed via two primary software components:

### 2.1 Optimized Web Runtime Layer (Nginx Alpine)
* Deployed using the 'nginx:alpine' base image to drastically reduce the deployment footprint and minimize potential security attack surfaces.
* Exposes standard web protocol pipelines inside an isolated network structure to handle inbound HTTP traffic securely.

### 2.2 Microservices Infrastructure Management (Docker Compose)
* Coordinates the multi-stage resource orchestration layer natively without host system dependency injection.
* Maps the private internal container HTTP server configuration cleanly onto custom host runtime port 8484.
* Implements static daemon restart policies to sustain continuous application availability during transient subsystem failures.

## 3. Storage Mechanics and Health Monitoring
To ensure production-grade reliability, the platform leverages isolated configuration controls:
* **Dynamic Storage Mapping:** Binds designated system directories directly to target container paths, enabling hot-reloading of interface assets.
* **Autonomous Container Self-Healing:** Embedded a scriptable Docker engine 'HEALTHCHECK' directive running execution loops every 10 seconds via internal loopback curl requests. If the web server runtime drops below acceptable status thresholds or experiences a hardware thread lockup, the container system automatically flags the node as unhealthy to trigger restoration scripts.

## 4. Production Video Demonstration (Demo)

### 4.1 Task 4: Live Web Deployment and Health Check Verification
This video demonstrates the end-to-end container initialization, continuous automated internal runtime logging verification via terminal commands, and live verification of the responsive interface running seamlessly over localhost port 8484.
* **Watch Video:** https://drive.google.com/file/d/1CFMZfXSnIvHpI7Mhcej-INkYhItL_Y83/view?usp=drive_link

## 5. Deployment Instructions

### 5.1 Execution
To build and execute the containerized infrastructure stack in a background detached state, run the following command in the root directory:

```bash
docker compose up -d
