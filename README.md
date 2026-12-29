# Cow wisdom web server

## Prerequisites

```
sudo apt install fortune-mod cowsay -y
```

## How to use?

1. Run `./wisecow.sh`
2. Point the browser to server port (default 4499)

## What to expect?
![wisecow](https://github.com/nyrahul/wisecow/assets/9133227/8d6bfde3-4a5a-480e-8d55-3fef60300d98)

# Problem Statement
Deploy the wisecow application as a k8s app

## Requirement
1. Create Dockerfile for the image and corresponding k8s manifest to deploy in k8s env. The wisecow service should be exposed as k8s service.
2. Github action for creating new image when changes are made to this repo
3. [Challenge goal]: Enable secure TLS communication for the wisecow app.

## Expected Artifacts
1. Github repo containing the app with corresponding dockerfile, k8s manifest, any other artifacts needed.
2. Github repo with corresponding github action.
3. Github repo should be kept private and the access should be enabled for following github IDs: nyrahul

---

# DevOps Implementation – Practical Assessment

## Problem Statement 1: Kubernetes Deployment

### Technologies Used
- Docker
- Kubernetes
- GitHub Actions
- GitHub Container Registry (GHCR)
- NGINX Ingress Controller
- TLS / HTTPS

### Implementation
- Created a Dockerfile to containerize the Wisecow application.
- Built and pushed the Docker image to GitHub Container Registry.
- Created Kubernetes Deployment and NodePort Service manifests.
- Configured NGINX Ingress for application routing.
- Configured TLS using a self-signed certificate.
- Implemented GitHub Actions CI/CD to build, push, and deploy the application.

### Kubernetes Manifests
- `deployment.yaml`
- `service.yaml`
- `ingress.yaml`

### CI/CD Workflow
`.github/workflows/ci-cd.yaml`

The workflow builds and pushes the Docker image and deploys the application to Kubernetes when code is pushed to the main branch.

## Problem Statement 2: Bash Automation

### 1. System Health Monitoring
File: `scripts/system_health_monitor.sh`

- Monitors CPU usage.
- Monitors memory usage.
- Monitors disk usage.
- Counts running processes.
- Displays alerts when usage exceeds 80%.
- Saves health information to a log file.

Run:
```bash
./scripts/system_health_monitor.sh
```

### 2. Application Health Checker
File: `scripts/app_health_checker.sh`

- Checks application availability using HTTP status codes.
- Displays application status as UP or DOWN.
- Supports checking a URL provided as an argument.

Run:
```bash
./scripts/app_health_checker.sh
```

## GitHub Repository
https://github.com/sabithauma09/wisecow-devops

## Conclusion
Successfully completed the Kubernetes deployment, TLS configuration, CI/CD automation, and two Bash scripting tasks.
