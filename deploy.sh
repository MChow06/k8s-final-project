#!/bin/bash
set -e

echo "=== 1. Starting Minikube Cluster ==="
minikube start --driver=docker --memory=2200mb

echo "=== 2. Checking Existing ConfigMaps, Deployments, and Services ==="
kubectl get configmaps
kubectl get deployments
kubectl get services

echo "=== 3. Deploying Storage & MySQL ConfigMap ==="
kubectl apply -f pv.yaml
kubectl apply -f pvc.yaml
kubectl apply -f mysql-configmap.yaml

echo "=== 4. Deploying MySQL, Jenkins, Nexus, and Webapp ==="
kubectl apply -f mysql-deployment.yaml
kubectl apply -f jenkins-deployment.yaml
kubectl apply -f nexus-deployment.yaml
kubectl apply -f webapp-deployment.yaml

echo "=== 5. Deploying Services ==="
kubectl apply -f service.yaml

echo "=== 6. Verifying All Resources ==="
kubectl get configmaps
kubectl get pv,pvc
kubectl get deployments
kubectl get pods
kubectl get services
echo "=== Deployment Complete! ==="
