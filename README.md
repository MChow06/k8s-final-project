# Kubernetes Final Project — CI/CD & Spring Boot Deployment

## Project Overview
This project deploys a Spring Boot + MySQL web application and a Jenkins + Sonatype Nexus CI/CD pipeline on a local Kubernetes (Minikube) cluster.

- **GitHub Repository:** https://github.com
- **Container Images Used:**
  - Jenkins: `jenkins/jenkins:lts`
  - Nexus: `sonatype/nexus3:latest`
  - MySQL: `mysql:8.0`
  - Spring Boot Webapp: `spring-boot-webapp:latest` (built inside Minikube Docker daemon from `Dockerfile.webapp`)

## Setup & Deployment Commands

### 1. Start Minikube Cluster
```bash
minikube start --driver=docker --memory=3500mb
```

### 2. Apply & Verify Storage and ConfigMap
- **PersistentVolume (`pv.yaml`):**
  ```bash
  kubectl apply -f pv.yaml
  kubectl get pv
  ```
- **PersistentVolumeClaim (`pvc.yaml`):**
  ```bash
  kubectl apply -f pvc.yaml
  kubectl get pvc
  ```
- **MySQL ConfigMap (`mysql-configmap.yaml`):**
  ```bash
  kubectl apply -f mysql-configmap.yaml
  kubectl get configmap mysql-config
  ```

### 3. Apply & Verify Application & CI/CD Deployments
- **MySQL Database (`mysql-deployment.yaml`):**
  ```bash
  kubectl apply -f mysql-deployment.yaml
  kubectl get deployments mysql
  kubectl get pods -l app=mysql
  ```
- **Jenkins CI Server (`jenkins-deployment.yaml`):**
  ```bash
  kubectl apply -f jenkins-deployment.yaml
  kubectl get deployments jenkins
  kubectl port-forward deployment/jenkins 8080:8080
  # URL: http://localhost:8080
  ```
- **Sonatype Nexus (`nexus-deployment.yaml`):**
  ```bash
  kubectl apply -f nexus-deployment.yaml
  kubectl get deployments nexus
  kubectl port-forward deployment/nexus 8081:8081
  # URL: http://localhost:8081
  ```
- **Spring Boot Webapp (`webapp-deployment.yaml`):**
  ```bash
  kubectl apply -f webapp-deployment.yaml
  kubectl get deployments webapp
  kubectl get pods -l app=webapp
  ```

### 4. Apply & Verify Services (`service.yaml`)
```bash
kubectl apply -f service.yaml
kubectl get services
kubectl port-forward service/webapp-service 8082:8080
# Test endpoints: http://localhost:8082/ and http://localhost:8082/messages
```

### 5. Automated Full Deployment (`deploy.sh`)
```bash
chmod +x deploy.sh
./deploy.sh
```
