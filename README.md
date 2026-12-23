![DevOps CI Pipeline](https://github.com/LiftedDevOps-10/devops-intern-final/actions/workflows/ci.yml/badge.svg?branch=main)

# DevOps Intern Final Assessment

**Author:** Olabisi Lifted

**Submission Date:** 21 December 2026

**Project Status:** Implementation in Progress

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

## 3. Project Architecture

The application follows this deployment workflow:

Developer
   |
   v
GitHub Repository
   |
   v
GitHub Actions
   |
   v
GitHub Container Registry
   |
   v
HashiCorp Nomad
   |
   v
NGINX Application
   |
   v
Promtail
   |
   v
Grafana Loki
   |
   v
Grafana

Consul provides service registration and health monitoring.

## 4. Repository Structure

The repository follows the directory structure specified
in the assessment requirements.

```text
devops-intern-final/
├── app/
├── docs/
│   └── screenshots/
│       ├── task-1-source-control/
│       └── task-2-linux-scripting/
├── monitoring/
├── nomad/
├── scripts/
│   ├── sysinfo.sh
│   └── healthcheck.sh
├── .gitignore
└── README.md
```

## 5. Implementation Progress

- [x] Initial repository setup
- [x] Project directory structure
- [x] Git ignore configuration
- [x] Linux scripting
- [ ] Docker containerisation
- [ ] GitHub Actions CI/CD
- [ ] Nomad orchestration
- [ ] Consul service discovery
- [ ] Loki log aggregation
- [ ] Grafana visualisation
- [ ] Final documentation and release

## 6. Troubleshooting

Implementation issues and their resolutions will be documented
as the project progresses.

## 7. Known Limitations

The project is currently under development.

Production limitations will be documented after implementation.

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

Commit messages follow this structure:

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

Task 2 implementation and validation evidence is stored in:

`docs/screenshots/task-2-linux-scripting/`

The screenshots cover:

1. System information script.
2. System information execution output.
3. Application healthcheck script.
4. Successful HTTP 200 healthcheck.
5. Failed HTTP healthcheck.
6. ShellCheck validation.
7. Executable file permissions.
8. Git executable permission tracking.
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

Screenshots are stored in:

`docs/screenshots/task-3-containerisation/`

Evidence includes:
1. Application homepage.
2. Custom NGINX configuration.
3. Dockerfile.
4. Successful Docker image build.
5. Docker image size.
6. Running container.
7. Non-root user verification.
8. Homepage curl response.
9. Health endpoint curl response.
10. Container health status.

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

Screenshots documenting the workflow, successful jobs, GHCR publication, README badge, and final warning-free pipeline are available in:

`docs/screenshots/task-4-continuous-integration/`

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

Screenshots documenting Nomad client readiness, GHCR image retrieval, job validation, deployment planning, successful deployment, running allocation, application health verification, Consul registration, and passing health checks are available in:

`docs/screenshots/task-5-nomad-orchestration/`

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

Display NGINX logs:

```logql
{job="nginx"}

Filter missing-page requests:
{job="nginx"} |= "/missing-page"

Filter HTTP 404 responses:
{job="nginx"} |= " 404 "

Start Monitoring Stack
docker compose -f monitoring/docker-compose.yaml up -d

Access Services
- Grafana: http://localhost:3000
- Loki: http://localhost:3100
- Promtail: http://localhost:9080
Configuration Files
See the monitoring/ directory for Docker Compose, Loki and Promtail configuration.

See [Loki Setup Documentation](monitoring/loki_setup.md) for detailed setup instructions, verification results and troubleshooting.
Screenshots
Evidence is available in docs/screenshots/task-6-log-aggregation/.
