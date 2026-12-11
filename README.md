# CI/CD Pipeline with Jenkins, Ansible, and Docker

## Overview
Automated CI/CD pipeline that provisions test/production environments using Ansible, containerizes a modular PHP web application with Docker, and orchestrates deployments via Jenkins on every push to the main branch.

## Problem Statement & Architecture
- **Version Control:** Git/GitHub triggers automated pipeline builds on push.
- **Configuration Management:** Ansible playbooks (`install-docker.yml`, `hosts.ini`) provision Docker and dependencies on target nodes.
- **Containerization:** Packages the PHP web application into a Docker image using `Dockerfile`.
- **Pipeline Orchestration:** Jenkins master/agent setup (`jenkins-agent/`, `Jenkinsfile`) automates build, test deployment, rollback on failure, and production promotion.

## Repository Structure
- `php-app/` — Application source, `Dockerfile`, `Jenkinsfile`, and agent compose configuration.
- `docker/` — Docker configuration files.
- `jenkins-agent/` — Jenkins agent `Dockerfile.jenkins-slave` and `docker-compose-slave.yml`.
- `install-docker.yml`, `hosts.ini`, `job1.sh`, `Job2.sh` — Ansible playbook, inventory, and job scripts.
- `docs/` — Local reference documentation (`.docx` files are excluded from Git via `.gitignore`).
