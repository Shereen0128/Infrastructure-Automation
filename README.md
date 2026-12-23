# Infrastructure Automation & Deployment Engineering

An end-to-end DevOps project demonstrating application containerization, database integration, infrastructure as code, and CI/CD automation using Docker, PostgreSQL, Terraform, Azure, and GitHub Actions.

## Project Overview

This project automates the deployment workflow of a Flask-based web application. Docker Compose runs the application and PostgreSQL database as separate services, Terraform defines the Azure infrastructure, and GitHub Actions automates testing and Docker image builds.

## Technology Stack

| Category | Technologies |
|---|---|
| Application | Python, Flask |
| Database | PostgreSQL |
| Containerization | Docker, Docker Compose |
| Infrastructure as Code | Terraform |
| Cloud Platform | Microsoft Azure |
| Container Registry | Azure Container Registry (ACR) |
| Deployment Platform | Azure Container Apps |
| Secrets Management | Azure Key Vault |
| CI/CD | GitHub Actions |
| Testing | Pytest |
| Production Server | Gunicorn |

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
│   └── outputs.tf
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
│   ├── github-actions-success.PNG
│   ├── Health check.PNG
│   ├── postgres-logs.PNG
│   └── terraform-validation.PNG
│
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
├── .gitignore
└── README.md
```

## Application Features

- Flask-based web application.
- Application health-check endpoint.
- PostgreSQL database connectivity endpoint.
- Separate application and database containers.
- Environment-based database configuration.
- Persistent PostgreSQL storage using a Docker named volume.
- Gunicorn as the production WSGI server.

## Run the Application Locally

### Prerequisites

- Docker Desktop
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/Shereen0128/Infrastructure-Automation.git
cd Infrastructure-Automation
```

### 2. Build and Start Services

```bash
docker compose up -d --build
```

### 3. Verify Running Containers

```bash
docker compose ps
```

### 4. Access the Application

| Endpoint | URL |
|---|---|
| Application Dashboard | http://localhost:5001 |
| Health Check | http://localhost:5001/health |
| Database Check | http://localhost:5001/db-check |

### 5. View Application Logs

```bash
docker compose logs -f
```

### 6. Stop Services

```bash
docker compose down
```

To remove containers and the persistent database volume:

```bash
docker compose down -v
```

**Note:** Removing the volume also deletes the locally persisted PostgreSQL data.

## Testing

The application uses Pytest for automated testing.

Install dependencies:

```bash
python -m pip install -r app/requirements.txt
```

Run the test suite:

```bash
python -m pytest -v
```

The database endpoint is unit-tested using a mocked database connection. Actual PostgreSQL connectivity is verified separately through Docker Compose.

## Infrastructure as Code — Terraform

Terraform configuration is maintained in the `terraform/` directory.

The planned Azure infrastructure includes:

- Azure Resource Group
- Azure Container Registry
- Azure Container Apps Environment
- Azure Container App

Initialize Terraform:

```bash
cd terraform
terraform init
```

Format the configuration:

```bash
terraform fmt
```

Validate the configuration:

```bash
terraform validate
```

Review the infrastructure plan:

```bash
terraform plan
```

After confirming the Azure subscription, permissions, and estimated costs, infrastructure can be provisioned using:

```bash
terraform apply
```

## CI/CD — GitHub Actions

GitHub Actions automates the continuous integration process.

The current CI workflow includes:

1. Checking out the source code.
2. Setting up the Python environment.
3. Installing application dependencies.
4. Running automated tests.
5. Building the Docker image.

Workflow configuration:

`.github/workflows/ci-cd.yml`

Pipeline execution can be monitored through the **Actions** tab of the GitHub repository.

<details>
<summary>CI Pipeline Evidence</summary>

![Successful GitHub Actions Pipeline](Screenshots/github-actions-success.PNG)

</details>

## Azure Deployment and Secrets Management

The planned cloud deployment architecture uses Azure Container Apps and Azure Container Registry.

Azure Key Vault is intended for secure application-secret management, with managed identity and least-privilege access.

Azure cloud deployment, Key Vault integration, and automated cloud delivery will be documented with verified configuration and deployment evidence once implemented.

## Project Screenshots

### 1. Application Dashboard

The Flask application running successfully in the browser.

![Application Dashboard](Screenshots/Dashboard.PNG)

### 2. Application Health Check

Verifies that the application is running and responding successfully.

![Application Health Check](Screenshots/Health%20check.PNG)

### 3. PostgreSQL Database Connectivity

Demonstrates successful connectivity between the Flask application and PostgreSQL.

![Database Connected](Screenshots/DB%20Connected.PNG)

### 4. PostgreSQL Container Logs

Shows PostgreSQL container initialization and database readiness.

![PostgreSQL Logs](Screenshots/postgres-logs.PNG)

### 5. Terraform Validation

Evidence of successful Terraform configuration validation.

![Terraform Validation](Screenshots/terraform-validation.PNG)

### 6. GitHub Actions Pipeline

Evidence of the successful automated CI pipeline execution.

![GitHub Actions Success](Screenshots/github-actions-success.PNG)

## Security Considerations

- Sensitive configuration must not be committed to Git.
- Environment variables are used for database configuration.
- Terraform state and variable files are excluded from version control.
- PostgreSQL is not exposed through a public host port.
- Azure deployment should use managed identity and least-privilege permissions.
- Cloud resources should be reviewed for cost and removed when no longer required.

## Author

**Shereen Hasnain**

GitHub: [Shereen0128](https://github.com/Shereen0128)

**Repository:** [Infrastructure-Automation](https://github.com/Shereen0128/Infrastructure-Automation)

---

*Developed as a practical DevOps Infrastructure Automation and Deployment Engineering project.*