\# DevOps Project - Terraform + Kubernetes + Docker



\## 🚀 Overview



This project demonstrates an end-to-end DevOps workflow using Docker, Kubernetes (Minikube), and Terraform.



\## 🛠️ Tech Stack



\* Docker

\* Kubernetes (Minikube)

\* Terraform

\* Node.js



\## ⚙️ Steps



1\. Build Docker image inside Minikube

2\. Deploy using Terraform

3\. Expose service using NodePort

4\. Access application in browser



\## 🧪 Commands Used



```

minikube image build -t devops-app:latest .

terraform init

terraform apply

kubectl get pods

kubectl expose deployment devops-app-terraform --type=NodePort --port=3000

minikube service devops-app-terraform

```



\## 🎯 Output



Application runs successfully on Kubernetes.



\## 💡 Learnings



\* Kubernetes deployment using Terraform

\* Debugging CrashLoopBackOff \& ImagePullBackOff

\* Containerization with Docker



