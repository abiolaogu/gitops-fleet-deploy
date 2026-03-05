# Runbooks

## Local Dev
- Use repo `Makefile` targets for lint/test/build/smoke.

## Deployment
- Apply Helm/Kustomize manifests via Fleet in GitOps repo.

## Incident Basics
- Validate health endpoints.
- Check audit logs and event bus status.
- Fail over to mock/sandbox adapters if upstream dependencies are unavailable.
