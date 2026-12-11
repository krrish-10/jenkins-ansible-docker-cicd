# Jenkins, Ansible & Docker CI/CD Pipeline

An automated CI/CD workflow that provisions target servers with Ansible, builds and containerizes a modular PHP web application with Docker, and orchestrates deployments through Jenkins.

## Key Features
- **Infrastructure Provisioning:** Automated Docker installation and host configuration using Ansible playbooks (`install-docker.yml`, `hosts.ini`).
- **Containerized Application:** Packages the PHP web application into a portable Docker image (`php-app/Dockerfile`).
- **Distributed Builds:** Includes Dockerized Jenkins agent configuration (`jenkins-agent/`) for isolated pipeline execution.
- **Automated Deployment & Cleanup:** Jenkins pipeline (`php-app/Jenkinsfile`) handles build, test deployment, and container cleanup on failure.

## Tech Stack
- **CI/CD:** Jenkins (Pipeline & Agent nodes)
- **Configuration Management:** Ansible
- **Containerization:** Docker, Docker Compose
- **Application:** PHP

## Repository Structure
```text
├── php-app/             # PHP web app, Dockerfile, Jenkinsfile
├── jenkins-agent/       # Jenkins agent Dockerfile and Compose config
├── docker/              # Docker configuration
├── install-docker.yml   # Ansible playbook to provision Docker
├── hosts.ini            # Ansible inventory
├── job1.sh / Job2.sh    # Pipeline helper scripts
└── docs/                # Local reference documentation
```

## Getting Started
1. Update `hosts.ini` with your target server IP addresses and SSH credentials.
2. Run the Ansible playbook to provision Docker on target hosts:
   ```bash
   ansible-playbook -i hosts.ini install-docker.yml
   ```
3. Configure a Jenkins Pipeline job pointing to `php-app/Jenkinsfile` and connect your Jenkins agent using `jenkins-agent/docker-compose-slave.yml`.
