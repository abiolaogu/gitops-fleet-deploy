# Security Policy

## Supported Versions
- `main` branch is supported.

## Reporting a Vulnerability
- Do not open public issues for sensitive security findings.
- Report privately to maintainers and include reproduction details.

## Baseline Controls
- Least privilege RBAC
- Default deny network policies
- Secrets via SOPS/External Secrets (no plaintext secrets in git)
- Audit logging enabled for core control flows
