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
