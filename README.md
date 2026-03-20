# Project_4_FortuneCloud_Intership
# Prometheus & Grafana on Kubernetes using Terraform & Helm

## 📌 Project Overview
This project demonstrates deployment of a monitoring stack (Prometheus and Grafana) on a Kubernetes cluster using Infrastructure as Code (IaC) tools.

## 🧱 Infrastructure Components
- AWS EC2 (Ubuntu 22.04)
- k3s (Lightweight Kubernetes)
- Terraform (Infrastructure as Code)
- Helm Provider (Application deployment)
- Prometheus (Monitoring)
- Grafana (Visualization)

---

## ⚙️ Architecture

EC2 Instance  
└── k3s Kubernetes Cluster  
  ├── Prometheus (Helm)  
  └── Grafana (Helm)  

---

## 🚀 Deployment Steps

### 1. Provision Infrastructure
- Launch EC2 instance
- Install k3s Kubernetes cluster

### 2. Configure Terraform
- Configure Kubernetes and Helm providers
- Define namespace

### 3. Deploy Monitoring Stack
- Prometheus deployed using Helm via Terraform
- Grafana deployed using Helm via Terraform

### 4. Expose Services
- Services configured as NodePort
- Access via EC2 public IP

---

## 🌐 Access URLs

- Grafana: http://<EC2-IP>:<NodePort>
- Prometheus: http://<EC2-IP>:<NodePort>

---

## 🔐 Grafana Credentials

Username: admin  
Password: Retrieved using:

```bash
kubectl get secret -n monitoring grafana -o jsonpath="{.data.admin-password}" | base64 --decode
