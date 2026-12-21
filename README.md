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

## 5. Implementation Progress

- [x] Initial repository setup
- [x] Project directory structure
- [x] Git ignore configuration
- [ ] Linux scripting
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

The project is currently lnder development.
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
