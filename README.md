# Infrastructure Automation & Deployment Engineering

An end-to-end DevOps project demonstrating containerized application deployment, PostgreSQL integration, Infrastructure as Code using Terraform, Linux-based execution, and CI/CD automation with GitHub Actions.

## Project Overview

This project demonstrates a practical DevOps workflow covering:

- Docker-based application containerization.
- Docker Compose orchestration.
- PostgreSQL database integration.
- Infrastructure as Code using Terraform.
- Automated application testing with Pytest.
- CI/CD automation using GitHub Actions.
- Docker image publishing to GitHub Container Registry (GHCR).
- Linux-based application deployment and verification.
- Application health checks and database connectivity testing.

## Architecture

```text
                 Developer
                     |
                     v
                GitHub Repo
                     |
                     v
               GitHub Actions
                     |
           +---------+---------+
           |                   |
           v                   v
       Run Pytest       Terraform Validate
           |
           v
       Docker Build
           |
           v
  GitHub Container Registry
           |
           v
     Docker Container
           |
           v
     Flask Application
           |
           v
        PostgreSQL
```

## Technology Stack

| Technology | Purpose |
|---|---|
| Python / Flask | Web application |
| PostgreSQL | Database |
| Docker | Application containerization |
| Docker Compose | Multi-container orchestration |
| Terraform | Infrastructure as Code |
| AzureRM Provider | Azure infrastructure configuration |
| GitHub Actions | CI/CD automation |
| GitHub Container Registry | Docker image storage |
| Pytest | Application testing |
| Gunicorn | Production WSGI server |
| Ubuntu Linux | Execution environment |

## Project Structure

```text
Infrastructure-Automation/
│
├── app/
│   ├── app.py
│   ├── requirements.txt
│   ├── templates/
│   │   └── index.html
│   └── static/
│       └── style.css
│
├── terraform/
│   ├── providers.tf
│   ├── variables.tf
│   ├── main.tf
│   ├── outputs.tf
│   └── .terraform.lock.hcl
│
├── tests/
│   └── test_app.py
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── Screenshots/
│   ├── Dashboard.PNG
│   ├── DB Connected.PNG
│   ├── Health check.PNG
│   ├── postgres-logs.PNG
│   ├── github-actions-success.PNG
│   ├── terraform-validation.PNG
│   ├── GHCR-health-check.PNG
│   │
│   └── Linux-Execution/
│       ├── docker-installation-and-status.PNG
│       ├── docker-hello-world.PNG
│       ├── github-repository-clone.PNG
│       ├── project-structure.PNG
│       ├── docker-compose-deployment.PNG
│       ├── application-and-database-health.PNG
│       ├── pytest-results.PNG
│       ├── terraform-version.PNG
│       ├── terraform-init.PNG
│       └── final-docker-status.PNG
│
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
├── .gitignore
└── README.md
```

## 1. Docker Compose & PostgreSQL

The Flask application and PostgreSQL database run as separate services using Docker Compose.

### Implemented Features

- Separate web and database containers.
- Environment-based database configuration.
- PostgreSQL named volume for persistent data.
- Database health check.
- Container restart policies.
- Internal service-to-service communication.
- Gunicorn as the application WSGI server.
- Non-root application user inside the Docker container.

### Run the Application

```bash
docker compose up -d --build
```

Open the application:

```text
http://localhost:5001
```

### Application Health Check

```text
http://localhost:5001/health
```

### Database Connectivity Check

```text
http://localhost:5001/db-check
```

Expected database response:

```json
{
  "database": "connected"
}
```

### Stop Services

```bash
docker compose down
```

## 2. Terraform Infrastructure as Code

Terraform configuration was created using the Azure Resource Manager provider.

### Infrastructure Resources Defined

- Azure Resource Group.
- Azure Container Registry.
- Azure Container Apps Environment.
- Azure Container App.
- Azure Key Vault.
- User Assigned Managed Identity.
- Key Vault RBAC role assignments.
- Container Registry pull permissions.
- Key Vault secret configuration.

### Terraform Commands

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialize Terraform:

```bash
terraform init
```

Format configuration:

```bash
terraform fmt -recursive
```

Validate configuration:

```bash
terraform validate
```

Generate an execution plan:

```bash
terraform plan
```

**Implementation Status:** Terraform installation, provider initialization, formatting checks, and configuration validation were completed successfully. Azure infrastructure was not applied or provisioned.

## 3. CI/CD Pipeline with GitHub Actions

GitHub Actions automates application testing, Docker image building, image publishing, and Terraform validation.

### Pipeline Jobs

**Job 1 – Application Testing**

- Checkout repository.
- Set up Python.
- Install dependencies.
- Execute Pytest.

**Job 2 – Docker Build & Push**

- Configure Docker Buildx.
- Authenticate with GitHub Container Registry.
- Build the Docker image.
- Publish the Docker image using the Git commit SHA as its tag.

**Job 3 – Terraform Validation**

- Set up Terraform.
- Check Terraform formatting.
- Initialize Terraform.
- Validate Terraform configuration.

### Container Registry

GitHub Container Registry (GHCR) is used for Docker image publishing.

**Published Image:**

```text
ghcr.io/shereen0128/infrastructure-automation/infrastructure-automation:139c4b331ab0fa825c1e4cb7aa05062316d8dbb4
```

Pull the image:

```bash
docker pull ghcr.io/shereen0128/infrastructure-automation/infrastructure-automation:139c4b331ab0fa825c1e4cb7aa05062316d8dbb4
```

Run the image locally:

```bash
docker run -d --name infraauto-ghcr-test -p 5055:5000 ghcr.io/shereen0128/infrastructure-automation/infrastructure-automation:139c4b331ab0fa825c1e4cb7
```

Verify the application:

```text
http://localhost:5055/health
```

Expected response:

```json
{
  "application": "Infrastructure Automation",
  "status": "healthy"
}
```

## 4. Testing & Verification

The following implementation checks were performed:

| Test | Result |
|---|---|
| Flask application | Passed |
| PostgreSQL connectivity | Passed |
| Docker image build | Passed |
| Docker Compose services | Passed |
| Pytest application tests | Passed |
| Terraform formatting check | Passed |
| Terraform initialization | Passed |
| Terraform validation | Passed |
| GitHub Actions workflow | Passed |
| GHCR image publishing | Passed |
| GHCR image pull | Passed |
| GHCR container startup | Passed |
| Application health endpoint | Passed |

**Pytest Result:** 3 tests passed successfully.

## 5. Linux VM Execution – Ubuntu on Azure

The project was cloned and executed on an Ubuntu Linux virtual machine hosted on Microsoft Azure.

### Environment Setup

The following tools were installed and configured:

- Ubuntu Linux.
- Docker Engine.
- Docker Compose.
- Terraform.
- Python and project dependencies.

### Practical Implementation

The following activities were successfully completed on the Linux VM:

- Cloned the Infrastructure-Automation GitHub repository.
- Installed and verified Docker Engine.
- Verified Docker using the Hello World container.
- Deployed Flask and PostgreSQL using Docker Compose.
- Verified the application health endpoint.
- Verified PostgreSQL database connectivity.
- Executed Pytest successfully with 3 passing tests.
- Installed Terraform and initialized the AzureRM provider.
- Verified Terraform configuration.
- Confirmed running Docker containers and service status.

### Application Health Verification

```bash
curl http://localhost:5001/health
```

Expected response:

```json
{
  "application": "Infrastructure Automation",
  "status": "healthy"
}
```

### Database Connectivity Verification

```bash
curl http://localhost:5001/db-check
```

Expected response:

```json
{
  "database": "connected"
}
```

### Test Results

```text
3 passed
```

**Cloud Deployment Note:** The Azure VM was used for Linux-based project execution and validation. Terraform-managed Azure application infrastructure was not applied. Azure Container Apps and the other planned Terraform resources were not provisioned.

## 6. Azure Deployment Status

Azure infrastructure configuration has been prepared using Terraform, including Container Apps, Azure Container Registry, Key Vault, managed identity, and RBAC permissions.

<badge color="warning">Azure infrastructure not deployed</badge>

Azure resources were intentionally not created during this implementation to avoid potentially chargeable cloud resources.

The following activities remain pending:

- Azure Container Registry image publishing.
- Azure Container Apps deployment.
- Actual Azure Key Vault integration verification.
- GitHub Actions OIDC authentication with Azure.
- Azure deployment automation.
- Azure revision rollback testing.

GHCR was used as an alternative image registry to demonstrate automated Docker image publishing and local container verification without provisioning Azure resources.

GHCR does not replace Azure Container Registry for the Azure-specific deployment requirements.

## 7. Security Considerations

- Database credentials are configured through environment variables.
- PostgreSQL is not exposed through a public host port.
- Docker application runs as a non-root user.
- Terraform state and variable files are excluded from Git.
- Secrets and credentials should never be committed to the repository.
- GitHub Actions uses the provided `GITHUB_TOKEN` for GHCR authentication.

## 8. Screenshots & Evidence

The following screenshots demonstrate the application's implementation, database integration, CI/CD pipeline, Terraform validation, and GHCR image verification.

### Application Dashboard

![Application Dashboard](Screenshots/Dashboard.PNG)

### Database Connectivity

![Database Connected](Screenshots/DB%20Connected.PNG)

### Application Health Check

![Application Health Check](Screenshots/Health%20check.PNG)

### PostgreSQL Logs

![PostgreSQL Logs](Screenshots/postgres-logs.PNG)

### GitHub Actions CI/CD Pipeline

![GitHub Actions Success](Screenshots/github-actions-success.PNG)

### Terraform Validation

![Terraform Validation](Screenshots/terraform-validation.PNG)

### GHCR Image Health Verification

![GHCR Health Check](Screenshots/GHCR-health-check.PNG)

### Linux VM Execution Evidence

**1. Docker Installation and Status**

![Docker Installation](Screenshots/Linux-Execution/docker-installation-and-status.PNG)

**2. Docker Hello World Verification**

![Docker Hello World](Screenshots/Linux-Execution/docker-hello-world.PNG)

**3. GitHub Repository Clone**

![Repository Clone](Screenshots/Linux-Execution/github-repository-clone.PNG)

**4. Project Structure**

![Project Structure](Screenshots/Linux-Execution/project-structure.PNG)

**5. Docker Compose Deployment**

![Docker Compose Deployment](Screenshots/Linux-Execution/docker-compose-deployment.PNG)

**6. Application and Database Health Verification**

![Application and Database Health](Screenshots/Linux-Execution/application-and-database-health.PNG)

**7. Pytest Results**

![Pytest Results](Screenshots/Linux-Execution/pytest-results.PNG)

**8. Terraform Version**

![Terraform Version](Screenshots/Linux-Execution/terraform-version.PNG)

**9. Terraform Initialization**

![Terraform Initialization](Screenshots/Linux-Execution/terraform-init.PNG)

**10. Final Docker Container Status**

![Final Docker Status](Screenshots/Linux-Execution/final-docker-status.PNG)

## 9. Future Improvements

- Provision and deploy infrastructure in Azure.
- Configure Azure Container Registry authentication.
- Implement GitHub Actions OIDC authentication with Azure.
- Deploy the Flask application to Azure Container Apps.
- Integrate Azure Key Vault with the deployed application.
- Implement deployment verification and revision rollback.
- Add automated monitoring and logging.

## GitHub Repository

[Infrastructure-Automation – GitHub](https://github.com/Shereen0128/Infrastructure-Automation)

---

**Project Status:** Docker containerization, PostgreSQL integration, Linux VM execution, application testing, Terraform configuration and validation, CI/CD automation, GHCR image publishing, and container verification completed. Azure application infrastructure deployment remains pending.
