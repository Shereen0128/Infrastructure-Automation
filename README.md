# Infrastructure Automation & Deployment Engineering

An end-to-end DevOps project demonstrating containerized application deployment, PostgreSQL integration, Infrastructure as Code using Terraform, and CI/CD automation with GitHub Actions.

## Project Overview

This project demonstrates a practical DevOps workflow covering:

- Docker-based application containerization.
- Docker Compose orchestration.
- PostgreSQL database integration.
- Infrastructure as Code using Terraform.
- Automated application testing with Pytest.
- CI/CD automation using GitHub Actions.
- Docker image publishing to GitHub Container Registry (GHCR).
- Application health checks and deployment verification.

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
        +--------+--------+
        |                 |
        v                 v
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
│   └── GHCR-health-check.PNG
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

Expected response:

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

**Deployment Status:** Terraform initialization, formatting, validation, and planning were completed successfully. The Azure infrastructure was not applied or provisioned.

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
- Publish the image using the Git commit SHA as its tag.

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
docker run -d --name infraauto-ghcr-test -p 5055:5000 ghcr.io/shereen0128/infrastructure-automation/infrastructure-automation:139c4b331ab0fa825c1e4cb7aa05062316d8dbb4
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
| Terraform formatting | Passed |
| Terraform validation | Passed |
| GitHub Actions workflow | Passed |
| GHCR image publishing | Passed |
| GHCR image pull | Passed |
| GHCR container startup | Passed |
| Application health endpoint | Passed |

## 5. Azure Deployment Status

Azure infrastructure configuration has been prepared using Terraform, including Container Apps, Azure Container Registry, Key Vault, managed identity, and RBAC permissions.

**Deployment Status: Not Applied**

Azure resources were intentionally not created during this implementation to avoid potentially chargeable cloud resources.

The following activities remain pending:

- Azure Container Registry image publishing.
- Azure Container Apps deployment.
- Actual Azure Key Vault integration verification.
- GitHub Actions OIDC authentication with Azure.
- Azure deployment automation.
- Azure revision rollback testing.

GHCR was used as an alternative image registry to demonstrate automated Docker image publishing and local container verification without provisioning Azure resources.

GHCR does not replace Azure Container Registry for the Azure-specific assignment requirements.

## 6. Security Considerations

- Database credentials are configured through environment variables.
- PostgreSQL is not exposed through a public host port.
- Docker application runs as a non-root user.
- Terraform state and variable files are excluded from Git.
- Secrets and credentials should never be committed to the repository.
- GitHub Actions uses the provided `GITHUB_TOKEN` for GHCR authentication.

## 7. Screenshots & Evidence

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

## 8. Future Improvements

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

**Project Status:** Docker containerization, PostgreSQL integration, Terraform configuration and validation, CI/CD testing, GHCR image publishing, and local image verification completed. Azure deployment remains pending.