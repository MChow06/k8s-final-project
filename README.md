# Kubernetes Final Project — CI/CD & Spring Boot Deployment

## Project Overview
This project deploys a complete CI/CD pipeline and Spring Boot + MySQL web application on a local Kubernetes (Minikube) cluster.

## Repository Contents
- `jenkins-deployment.yaml` — Jenkins CI server deployment
- `nexus-deployment.yaml` — Sonatype Nexus Repository Manager deployment
- `mysql-deployment.yaml` — MySQL 8.0 database deployment
- `mysql-configmap.yaml` — MySQL database name and user credentials ConfigMap
- `pv.yaml` & `pvc.yaml` — 1Gi PersistentVolume and PersistentVolumeClaim for MySQL storage
- `webapp-deployment.yaml` — Spring Boot web application deployment connected to MySQL
- `service.yaml` — Kubernetes Services exposing MySQL, Webapp, Jenkins, and Nexus
- `Jenkinsfile` — Automated pipeline to checkout code, build the Maven JAR, and upload it to Nexus
- `deploy.sh` — Automated cluster startup, deployment, and verification script

## How to Run
```bash
chmod +x deploy.sh
./deploy.sh
```
