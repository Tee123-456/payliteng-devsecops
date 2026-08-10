# DevSecOps Pipeline Project — Mini Project 3

A sample Flask application with a complete GitHub Actions security pipeline covering secret detection, SAST, dependency scanning, container scanning, and IaC scanning.

## Pipeline components

| Stage | Tool | Blocks on |
|---|---|---|
| Secret detection | TruffleHog | Any verified secret found |
| SAST (Python) | Bandit | Medium+ severity/confidence |
| Dependency CVEs | Safety | Any known vulnerability |
| Container image scan | Trivy | HIGH/CRITICAL CVEs |
| IaC scan | Checkov | Any failed check |

## Structure

- app/ — sample Flask app + requirements.txt
- Dockerfile — container build definition
- terraform/main.tf — sample IaC
- .github/workflows/security-pipeline.yml — the CI pipeline

## Demo flow (failing then passing)

1. Commit 1 (vulnerable state): fails Bandit, Safety, Trivy, and Checkov jobs.
2. Commit 2 (remediated state): fix findings below, push again, pipeline passes.

## Remediation checklist for the passing commit

- app/app.py: remove eval(), remove shell=True, remove hardcoded password, disable debug mode.
- app/requirements.txt: upgrade Flask, PyYAML, and requests to current patched versions.
- Dockerfile: switch to python:3.11-slim, drop unnecessary packages, add a non-root USER, remove hardcoded ENV secrets, drop EXPOSE 22/3306, fix file permissions.
- terraform/main.tf: remove public ACL on the S3 bucket, set publicly_accessible = false and storage_encrypted = true on RDS, remove hardcoded DB password, restrict the security group to specific ports, enable CloudTrail log file validation.
