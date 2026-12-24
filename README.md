# DevOps Intern Final Assessment

[![CI Pipeline](https://github.com/LiftedDevOps-10/devops-intern-final/actions/workflows/ci.yml/badge.svg)](https://github.com/LiftedDevOps-10/devops-intern-final/actions/workflows/ci.yml)

**Author:** Olabisi Lifted

**Submission Date:** 24 December 2026

**Project Status:** Implementation Complete — Documentation and Final Review in Progress

## 1. Project Overview

This project implements an end-to-end DevOps deployment pipeline
for a containerised NGINX web application.

The project demonstrates the integration of source control,
Linux scripting, Docker containerisation, continuous integration,
container registry, workload orchestration, service discovery
and centralised log aggregation.

## 2. Technology Stack

| Technology | Purpose |
|---|---|
| Git | Version control |
| GitHub | Source code management |
| Linux | Operating environment |
| Bash | Shell scripting |
| ShellCheck | Shell script analysis |
| Docker | Containerisation |
| NGINX | Web server |
| GitHub Actions | Continuous Integration |
| GitHub Container Registry | Container image storage |
| HashiCorp Nomad | Container orchestration |
| HashiCorp Consul | Service discovery |
| Grafana Loki | Log aggregation |
| Promtail | Log collection |
| Grafana | Log visualisation |

## Prerequisites

The following tools were used to build, validate, and run this project.

| Tool | Tested Version | Purpose |
|---|---|---|
| Git | Installed version | Version control |
| Docker | 29.7.2 | Container build and execution |
| HashiCorp Nomad | 2.1.1 | Container orchestration |
| HashiCorp Consul | 2.1.1 | Service discovery and health monitoring |
| ShellCheck | 0.9.0 | Bash script validation |
| GitHub Account | Active account | Source control and CI pipeline |
| Docker Compose | Docker Compose plugin | Monitoring stack deployment |

### Additional Requirements

- Ubuntu or another compatible Linux environment.
- Internet connectivity for downloading container images.
- A GitHub account with access to the project repository.
- A GitHub Container Registry account or access token if pulling private images.
- Appropriate Docker permissions.
- Configured monitoring environment variables using `monitoring/.env.example` as a template.

## 3. Project Architecture

The project implements an end-to-end DevOps pipeline connecting source control, continuous integration, container publishing, workload orchestration, service discovery, and centralized monitoring.

### Deployment Pipeline

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions CI Pipeline]
    C --> D[Lint, Build and Test]
    D --> E[GitHub Container Registry]
    E --> F[HashiCorp Nomad]
    F --> G[NGINX Application]

    F <--> H[HashiCorp Consul]

    G --> I[Promtail]
    I --> J[Grafana Loki]
    J --> K[Grafana Dashboard]
```

### Component Responsibilities

- **GitHub:** Source code management and version control.
- **GitHub Actions:** Automated linting, image building, testing, and publishing.
- **GHCR:** Stores the container image.
- **Nomad:** Schedules and manages the NGINX container.
- **Consul:** Provides service registration and health monitoring.
- **Promtail:** Collects Docker container logs.
- **Loki:** Stores and indexes application logs.
- **Grafana:** Provides log exploration and visualization.

## 4. Repository Structure

The repository is organized into application files, CI automation, container orchestration, monitoring configuration, Linux scripts, and assessment evidence.

```text
devops-intern-final/
├── .github/
│   └── workflows/
│       └── ci.yml
├── app/
│   ├── Dockerfile
│   ├── index.html
│   └── nginx.conf
├── docs/
│   └── screenshots/
│       ├── task-1-source-control/
│       ├── task-2-linux-scripting/
│       ├── task-3-containerisation/
│       ├── task-4-continuous-integration/
│       ├── task-5-nomad-orchestration/
│       └── task-6-log-aggregation/
├── monitoring/
│   ├── .env.example
│   ├── docker-compose.yaml
│   ├── loki-config.yaml
│   ├── loki_setup.md
│   └── promtail-config.yaml
├── nomad/
│   └── nginx-app.nomad.hcl
├── scripts/
│   ├── healthcheck.sh
│   └── sysinfo.sh
├── .gitignore
└── README.md
```

The actual `monitoring/.env` file is excluded from version control to protect sensitive configuration values.

## 5. Implementation Progress

- [x] Initial repository setup
- [x] Project directory structure
- [x] Git ignore configuration
- [x] Linux scripting
- [x] Docker containerisation
- [x] GitHub Actions CI/CD
- [x] Nomad orchestration
- [x] Consul service discovery
- [x] Loki log aggregation
- [x] Grafana visualisation
- [ ] Final documentation and release

## 6. Troubleshooting

The following issues were encountered during implementation and resolved.

### 6.1 GitHub Authentication Failure

**Problem:** Git operations failed with an authentication error:

`Invalid username or token. Password authentication is not supported for Git operations.`

**Resolution:** GitHub authentication was corrected using a valid Personal Access Token. Subsequent push and pull operations completed successfully.

### 6.2 Grafana Displayed No Log Entries

**Problem:** Grafana Explore initially displayed no available NGINX log entries.

**Resolution:** The NGINX application was used to generate a test request, including a 404 response. Promtail collected the Docker container logs, and Loki successfully ingested them. LogQL queries were then used to verify the entries in Grafana.

### 6.3 Promtail Log Access

**Problem:** Promtail required appropriate permissions to read Docker container log files.

**Resolution:** The Promtail container was configured with the necessary permissions and access to the Docker log directory. Log collection was subsequently verified through Loki.

## 7. Known Limitations

Although the assessment demonstrates an end-to-end DevOps workflow, some aspects are intended for learning and demonstration rather than production deployment.

- **Single-node environment:** Nomad and Consul run in a development environment rather than a highly available cluster.
- **Local monitoring:** Grafana and Loki are deployed locally using Docker Compose.
- **Security hardening:** Production-grade TLS, centralized secrets management, and comprehensive access controls require further implementation.
- **Monitoring and alerting:** Log aggregation is implemented, but advanced alerting and automated incident response are not included.
- **Infrastructure resilience:** High availability, automated backups, and disaster recovery are outside the current implementation scope.

### Future Improvements

- Deploy a multi-node Nomad and Consul cluster.
- Introduce HTTPS and stronger security controls.
- Implement automated monitoring alerts.
- Add infrastructure backup and recovery procedures.
- Explore cloud-based deployment and scaling.


## 8. Source Control Workflow

The project uses Git and GitHub for version control and collaborative development.

The source control workflow follows these practices:

- `main` is the primary branch.
- New development work is carried out on dedicated feature branches.
- Commit messages follow the Conventional Commits format.
- Changes are pushed to GitHub through feature branches.
- Pull Requests are created for review before merging into `main`.
- Completed and reviewed changes are merged into `main`.

### Branch Naming Convention

Feature branches follow this format:

`feature/<short-description>`

Example:

`feature/source-control-workflow`

### Commit Message Convention

Commit messages generally follow the Conventional Commits format, using prefixes such as `feat:`, `ci:`, and `docs:`. Descriptive commit messages are also used where appropriate.

`type: short description`

Example:

`docs: document source control workflow`

### Pull Request Process

1. Create a feature branch.
2. Implement the required changes.
3. Commit changes using Conventional Commits.
4. Push the feature branch to GitHub.
5. Open a Pull Request against `main`.
6. Review the changes before merging.

### Task 1 Evidence Screenshots

The following screenshots provide evidence of repository setup, Git configuration, version control operations, and successful Pull Request integration.

**1. GitHub Repository**

![GitHub Repository](docs/screenshots/task-1-source-control/01-github-repository.png)

**2. Project Structure**

![Project Structure](docs/screenshots/task-1-source-control/02-project-structure.png)

**3. Git Ignore Configuration**

![Git Ignore](docs/screenshots/task-1-source-control/03-gitignore.png)

**4. Initial Commit**

![Initial Commit](docs/screenshots/task-1-source-control/04-initial-commit.png)

**5. GitHub Upload Confirmation**

![GitHub Upload](docs/screenshots/task-1-source-control/05-github-upload-confirmation.png)

**6. Merged Pull Request**

![Merged Pull Request](docs/screenshots/task-1-source-control/06-pull-request-merged.png)

**7. Git Merge History**

![Git Merge History](docs/screenshots/task-1-source-control/07-git-merge-history.png)

## 9. Linux Scripting

Task 2 implements two Bash scripts under the `scripts/` directory.

Both scripts use strict error handling with:

`set -euo pipefail`

### 9.1 System Information Script

**File:** `scripts/sysinfo.sh`

The script collects and displays essential host environment information.

Features:

- Current username and effective UID.
- Hostname and kernel release.
- System date in ISO-8601 format.
- Disk usage in human-readable format.
- Memory usage.
- Docker daemon status.

Run the script:

```bash
./scripts/sysinfo.sh
```

#### Sample Output

```text
====================================
        SYSTEM INFORMATION
====================================
Current User: lifted
Effective UID: 1000
Hostname: DESKTOP-3D6F54V
Kernel Release: 6.6.87.2-microsoft-standard-WSL2
System Date: 2026-12-22T12:40:32+01:00

========== DISK USAGE ==============
Filesystem      Size  Used Avail Use%
/dev/sdd       1007G   14G  943G   2%

========== MEMORY USAGE ===========
Mem:           3.8Gi       1.1Gi       2.3Gi
Swap:          1.0Gi          0B       1.0Gi

========== DOCKER STATUS ===========
Docker daemon: RUNNING

====================================
       SYSTEM REPORT COMPLETE
====================================
```

Disk and memory figures may vary depending on the host environment.

### 9.2 Application Healthcheck Script

**File:** `scripts/healthcheck.sh`

The script verifies application availability through an HTTP request.

Features:

- Accepts a target URL as its first argument.
- Defaults to `http://localhost:8080`.
- Uses `curl` to issue an HTTP request.
- Verifies that the HTTP response status is `200`.
- Returns exit code `0` on success.
- Returns a non-zero exit code on failure.
- Prints clear diagnostic messages.

Run with the default URL:

```bash
./scripts/healthcheck.sh
```

Run with a custom URL:

```bash
./scripts/healthcheck.sh http://127.0.0.1:8000
```

#### Successful Healthcheck Output

```text
====================================
        APPLICATION HEALTHCHECK
====================================
Target URL: http://127.0.0.1:8000
SUCCESS: Application is healthy.
HTTP Status: 200
```

#### Failed Healthcheck Output

```text
====================================
        APPLICATION HEALTHCHECK
====================================
Target URL: http://localhost:8080
FAILURE: Application returned HTTP 403.
Exit code: 1
```

### 9.3 Script Validation

Both scripts were analysed using ShellCheck version 0.9.0.

Validation command:

```bash
shellcheck scripts/sysinfo.sh scripts/healthcheck.sh
```

Result:

```text
PASS: Both scripts are ShellCheck-clean.
```

No ShellCheck errors or warnings were reported.

### 9.4 Executable Permissions

Both scripts were made executable:

```bash
chmod +x scripts/sysinfo.sh scripts/healthcheck.sh
```

Git executable permissions were explicitly recorded using:

```bash
git update-index --chmod=+x scripts/sysinfo.sh scripts/healthcheck.sh
```

Git verification:

```bash
git ls-files --stage scripts/
```

Expected file mode:

```text
100755 scripts/healthcheck.sh
100755 scripts/sysinfo.sh
```

The `100755` mode confirms that Git tracks both scripts as executable.

### 9.5 Evidence Screenshots

The following screenshots demonstrate the implementation, execution, validation, and Git permission tracking of both Linux Bash scripts.

**1. System Information Script**

![System Information Script](docs/screenshots/task-2-linux-scripting/01-sysinfo-script.png)

**2. System Information Execution Output**

![System Information Output](docs/screenshots/task-2-linux-scripting/02-sysinfo-output.png)

**3. Application Healthcheck Script**

![Healthcheck Script](docs/screenshots/task-2-linux-scripting/03-healthcheck-script.png)

**4. Successful Healthcheck**

![Successful Healthcheck](docs/screenshots/task-2-linux-scripting/04-healthcheck-success.png)

**5. Failed Healthcheck**

![Failed Healthcheck](docs/screenshots/task-2-linux-scripting/05-healthcheck-failure.png)

**6. ShellCheck Validation**

![ShellCheck Results](docs/screenshots/task-2-linux-scripting/06-shellcheck-results.png)

**7. Executable Permissions**

![Executable Permissions](docs/screenshots/task-2-linux-scripting/07-executable-permissions.png)

**8. Git Executable Permission Tracking**

![Git Executable Tracking](docs/screenshots/task-2-linux-scripting/08-git-executable-tracking.png)

## Task 3: Containerisation

### Overview

Built a lightweight, production-shaped NGINX Docker image to serve the assessment application.

The container:
- Uses the pinned `nginx:1.27-alpine` base image.
- Serves the application on port `8080`.
- Runs NGINX as a non-root user (`101:101`).
- Provides a `/healthz` health-check endpoint.
- Includes a Docker `HEALTHCHECK` instruction.
- Accepts a `BUILD_SHA` build argument and exposes it in the homepage and HTTP response header.
- Uses `/tmp` for NGINX temporary files to support non-root execution.

### Build the Docker Image

```bash
BUILD_SHA=$(git rev-parse --short HEAD)

docker build \
  --build-arg BUILD_SHA="$BUILD_SHA" \
  -t lifted-devops-nginx:v1.0 \
  -f app/Dockerfile app
```

### Run the Container

```bash
docker run -d \
  --name lifted-nginx-assessment \
  -p 8083:8080 \
  lifted-devops-nginx:v1.0
```

### Image Size

Image inspection:

```bash
docker image inspect lifted-devops-nginx:v1.0 \
  --format='Image size: {{.Size}} bytes'
```

Result:

```text
Image size: 20980069 bytes
```

Docker image listing reports:

| Measurement | Result |
|---|---:|
| Content size | 21 MB |
| Image size | 20,980,069 bytes |
| Docker disk usage | 73.7 MB |

The image content size is below the required 60 MB limit. Docker's disk-usage figure includes shared image layers.

### Application Verification

Homepage:

```bash
curl -i http://localhost:8083/
```

Expected result:
- HTTP status: `200 OK`
- Response header: `X-Build-SHA: 0fc5998`
- Homepage displays the project title, author, assessment date and build ID.

Health endpoint:

```bash
curl -i http://localhost:8083/healthz
```

Expected result:

```text
HTTP/1.1 200 OK
X-Build-SHA: 0fc5998

healthy
```

### Non-Root Execution Verification

```bash
docker exec lifted-nginx-assessment id
```

Result:

```text
uid=101(nginx) gid=101(nginx) groups=101(nginx)
```

### Container Health Verification

```bash
docker inspect lifted-nginx-assessment \
  --format='Container: {{.Name}}{{println}}Status: {{.State.Status}}{{println}}Health: {{.State.Health.Status}}{{println}}User: {{.Config.User}}{{println}}Image: {{.Config.Image}}'
```

Verified:
- Container status: `running`
- Health status: `healthy`
- Runtime user: `101:101`

### Task 3 Evidence

The following screenshots demonstrate the Docker image build, container execution, application accessibility, security configuration, and health verification.

**1. Application Homepage**

![Application Homepage](docs/screenshots/task-3-containerisation/01-application-homepage.png)

**2. Custom NGINX Configuration**

![NGINX Configuration](docs/screenshots/task-3-containerisation/02-nginx-configuration.png)

**3. Dockerfile**

![Dockerfile](docs/screenshots/task-3-containerisation/03-dockerfile.png)

**4. Successful Docker Image Build**

![Docker Build](docs/screenshots/task-3-containerisation/04-docker-build-success.png)

**5. Docker Image Size**

![Docker Image Size](docs/screenshots/task-3-containerisation/05-docker-image-size.png)

**6. Running Container**

![Running Container](docs/screenshots/task-3-containerisation/06-container-running.png)

**7. Non-Root User Verification**

![Non-Root User](docs/screenshots/task-3-containerisation/07-non-root-user.png)

**8. Homepage HTTP Response**

![Homepage Curl](docs/screenshots/task-3-containerisation/08-homepage-curl.png)

**9. Health Endpoint HTTP Response**

![Healthcheck Curl](docs/screenshots/task-3-containerisation/09-healthcheck-curl.png)

**10. Container Health Status**

![Container Health](docs/screenshots/task-3-containerisation/10-container-health-status.png)

## Task 4: Continuous Integration (GitHub Actions)

Implemented an automated CI/CD workflow using GitHub Actions to validate, build, test, and publish the containerized NGINX application.

### Workflow Configuration

Workflow file: `.github/workflows/ci.yml`

The pipeline is triggered by:
- Pushes to the `main` branch.
- Pull requests targeting the `main` branch.

### Pipeline Jobs

| Job | Description |
|---|---|
| Lint | Runs ShellCheck on shell scripts and Hadolint on the Dockerfile. |
| Build | Builds the Docker image and injects the Git commit SHA as a build argument. |
| Test | Starts the container, checks readiness, and verifies the health endpoint returns HTTP 200. |
| Publish | Publishes the image to GitHub Container Registry (GHCR) when changes are pushed to `main`. |

### Container Image Publishing

Published image:

`ghcr.io/lifteddevops-10/devops-intern-final`

Image tags:
- `latest`
- Git commit SHA

Publishing uses GitHub's built-in `GITHUB_TOKEN` with restricted package permissions. No long-lived registry credentials are stored in the repository.

### Security and Reliability

- GitHub Actions dependencies use Node.js 24-compatible major versions.
- Workflow permissions follow the principle of least privilege.
- Automated linting and container health checks run before publishing.
- The publish job runs only after the lint, build, and test jobs succeed.

### Evidence

The following screenshots demonstrate the GitHub Actions workflow, successful validation jobs, container testing, GHCR publication, and final CI pipeline status.

**1. GitHub Actions Workflow**

![GitHub Actions Workflow](docs/screenshots/task-4-continuous-integration/01-github-actions-workflow.png)

**2. ShellCheck Lint Success**

![ShellCheck Success](docs/screenshots/task-4-continuous-integration/02-shellcheck-lint-success.png)

**3. Hadolint Validation Success**

![Hadolint Success](docs/screenshots/task-4-continuous-integration/03-hadolint-success.png)

**4. Docker Build Job Success**

![Docker Build](docs/screenshots/task-4-continuous-integration/04-docker-build-image-job-success.png)

**5. Container Test Success**

![Container Test](docs/screenshots/task-4-continuous-integration/05-test-container-success.png)

**6. Green GitHub Actions Pipeline**

![Green Pipeline](docs/screenshots/task-4-continuous-integration/06-github-actions-pipeline-green.png)

**7. GHCR Publish Job Success**

![GHCR Publish](docs/screenshots/task-4-continuous-integration/07-ghcr-publish-job-success.png)

**8. Published Container Images**

![GHCR Images](docs/screenshots/task-4-continuous-integration/08-ghcr-published-images.png)

**9. README Workflow Badge**

![README CI Badge](docs/screenshots/task-4-continuous-integration/09-readme-workflow-badge.png)

**10. Final Warning-Free Pipeline**

![Warning-Free Pipeline](docs/screenshots/task-4-continuous-integration/10-final-pipeline-no-warnings.png)

## Task 5: Container Orchestration with HashiCorp Nomad

### Overview

Implemented container orchestration using HashiCorp Nomad to deploy and manage the containerized NGINX application.

The application image is retrieved from GitHub Container Registry (GHCR), deployed using the Docker task driver, and monitored through Consul service discovery and HTTP health checks.

### Nomad Job Configuration

Job specification:

`nomad/nginx-app.nomad.hcl`

The configuration includes:

- Service-type Nomad job.
- One task group with one NGINX task.
- Docker driver.
- GHCR image with a parameterized image tag.
- Dynamic HTTP port allocation mapped to container port `8080`.
- Consul service registration.
- HTTP health check on `/healthz`.
- Restart and rescheduling policies.
- Rolling deployment configuration with automatic rollback.
- Five-second shutdown delay.

### Resource Allocation

| Resource | Configuration |
|---|---|
| CPU | 100 MHz |
| Memory | 64 MB |
| Task count | 1 |
| Container port | 8080 |
| Port allocation | Dynamic |

### Deployment Process

The following commands were used to validate and deploy the Nomad job:

**1. Validate the job specification**

```bash
nomad job validate nomad/nginx-app.nomad.hcl
```

Result: Job validation successful without warnings.

**2. Generate deployment plan**

```bash
nomad job plan nomad/nginx-app.nomad.hcl
```

Result: All tasks successfully allocated.

**3. Deploy the application**

```bash
nomad job run nomad/nginx-app.nomad.hcl
```

Result: Deployment completed successfully.

**4. Verify job status**

```bash
nomad job status nginx-app
```

Result:
- Job status: Running.
- Desired allocations: 1.
- Running allocations: 1.
- Healthy allocations: 1.
- Unhealthy allocations: 0.

**5. Inspect allocation**

```bash
nomad alloc status 3b822d49
```

Result:
- Client status: Running.
- Deployment health: Healthy.
- Task status: Running.
- Restarts: 0.
- Dynamically allocated host port: 28654.

### Application Health Verification

The application was tested through its dynamically allocated port:

```bash
curl -i http://127.0.0.1:28654/healthz
```

Result:

```text
HTTP/1.1 200 OK
Server: nginx/1.27.5
healthy
```

### Consul Service Discovery and Health Monitoring

The NGINX application was successfully registered with Consul.

Verify registered services:

```bash
consul catalog services
```

Verify the service health check:

```bash
curl -s http://127.0.0.1:8500/v1/health/service/nginx-app?pretty
```

Health-check configuration:

| Setting | Value |
|---|---|
| Service | nginx-app |
| Check name | nginx-health |
| Check type | HTTP |
| Endpoint | /healthz |
| Interval | 10 seconds |
| Timeout | 2 seconds |
| Health status | Passing |

Consul returned:

```text
Status: passing
HTTP GET http://127.0.0.1:28654/healthz: 200 OK
Output: healthy
```

### Task 5 Evidence

The following screenshots demonstrate Nomad client readiness, container image retrieval, job validation, deployment, application health verification, and Consul service discovery.

**1. Nomad Client Node Ready**

![Nomad Client](docs/screenshots/task-5-nomad-orchestration/01-nomad-client-node-ready.png)

**2. GHCR Image Pulled**

![GHCR Image](docs/screenshots/task-5-nomad-orchestration/02-ghcr-image-pulled.png)

**3. Nomad Job Plan**

![Nomad Job Plan](docs/screenshots/task-5-nomad-orchestration/03-nomad-job-plan.png)

**4. Successful Nomad Deployment**

![Nomad Deployment](docs/screenshots/task-5-nomad-orchestration/04-nomad-deployment-success.png)

**5. Nomad Job Running**

![Nomad Job Status](docs/screenshots/task-5-nomad-orchestration/05-nomad-job-status-running.png)

**6. Healthy Nomad Allocation**

![Nomad Allocation](docs/screenshots/task-5-nomad-orchestration/06-nomad-allocation-healthy.png)

**7. NGINX HTTP Health Check**

![NGINX Health Check](docs/screenshots/task-5-nomad-orchestration/07-nginx-health-check-200.png)

**8. Consul Service Registration**

![Consul Service](docs/screenshots/task-5-nomad-orchestration/08-consul-service-registration.png)

**9. Consul Health Check Passing**

![Consul Health Check](docs/screenshots/task-5-nomad-orchestration/09-consul-health-check-passing.png)

## Task 6: Log Aggregation with Grafana Loki

Implemented centralized log aggregation for the Nomad-deployed NGINX application using Grafana Loki, Promtail and Grafana.

### Architecture

NGINX → Promtail → Loki → Grafana Explore

### Components

- Grafana Loki 3.5.0 – log storage and querying.
- Grafana Promtail 3.5.0 – Docker container log collection.
- Grafana 12.3.0 – log visualization and exploration.

### Features

- Docker JSON log collection from the Nomad NGINX allocation.
- Custom labels: `job`, `container`, `service`, and `nomad_alloc_id`.
- Grafana connected to Loki as a data source.
- LogQL queries for NGINX access logs.
- Verified HTTP 404 responses using LogQL.

### Example LogQL Queries

**Display NGINX logs:**

```logql
{job="nginx"}
```

**Filter missing-page requests:**

```logql
{job="nginx"} |= "/missing-page"
```

**Filter HTTP 404 responses:**

```logql
{job="nginx"} |= " 404 "
```

### Start Monitoring Stack

```bash
docker compose -f monitoring/docker-compose.yaml up -d
```

### Access Monitoring Services

- Grafana: `http://localhost:3000`
- Loki: `http://localhost:3100`
- Promtail: `http://localhost:9080`

### Configuration Files

See the `monitoring/` directory for Docker Compose, Loki, and Promtail configuration files.

See [Loki Setup Documentation](monitoring/loki_setup.md) for detailed setup instructions, verification results, and troubleshooting.

### Monitoring Stack Quick Start

The monitoring stack uses Docker Compose to run Grafana, Loki, and Promtail.

#### Prerequisites

- Docker Engine
- Docker Compose plugin
- Access to Docker container logs

#### 1. Configure Environment Variables

From the repository root, create the monitoring environment file:

```bash
cp monitoring/.env.example monitoring/.env
```

Edit `monitoring/.env` and set a secure value for:

```env
GRAFANA_ADMIN_PASSWORD=your_secure_password
```

The `.env` file contains local credentials and must not be committed to Git.

#### 2. Start the Monitoring Stack

Run:

```bash
docker compose -f monitoring/docker-compose.yaml up -d
```

#### 3. Verify the Services

Check that the containers are running:

```bash
docker compose -f monitoring/docker-compose.yaml ps
```

#### 4. Access the Monitoring Interfaces

| Service | URL | Purpose |
|---|---|---|
| Grafana | http://localhost:3000 | Log exploration and visualization |
| Loki | http://localhost:3100 | Log storage and querying |
| Promtail | http://localhost:9080 | Log collection |

Grafana login:
- Username: `admin`
- Password: The value configured in `monitoring/.env`.

#### 5. Stop the Monitoring Stack

To stop the services while preserving their named volumes:

```bash
docker compose -f monitoring/docker-compose.yaml down
```

The named volumes preserve monitoring data between normal shutdowns and restarts.

### Task 6 Evidence Screenshots

The following screenshots demonstrate monitoring deployment, log collection, Grafana configuration, and successful LogQL queries.

**1. Monitoring Directory**

![Monitoring Directory](docs/screenshots/task-6-log-aggregation/01-monitoring-directory.png)

**2. Monitoring Stack Running**

![Monitoring Stack](docs/screenshots/task-6-log-aggregation/02-monitoring-stack-running.png)

**3. Promtail Logs Scraped**

![Promtail Logs](docs/screenshots/task-6-log-aggregation/03-promtail-logs-scraped.png)

**4. Grafana Loki Data Source**

![Grafana Loki Data Source](docs/screenshots/task-6-log-aggregation/04-grafana-loki-datasource.png)

**5. NGINX 404 Request Generated**

![NGINX 404 Request](docs/screenshots/task-6-log-aggregation/05-nginx-404-generated.png)

**6. Grafana Explore NGINX Logs**

![Grafana Explore](docs/screenshots/task-6-log-aggregation/06-grafana-explore-nginx-logs.png)

**7. LogQL Non-200 Response Query**

![LogQL Query](docs/screenshots/task-6-log-aggregation/07-logql-non-200-query.png)
