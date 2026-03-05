# gitops-fleet-deploy

Rancher Fleet GitOps source-of-truth for sovereign cloud platform clusters, infrastructure bundles, and application deployments.

## Architecture

- `clusters/`: per-region cluster registration and labels.
- `apps/`: platform service workloads.
- `infra/`: networking, storage classes, observability, policy, secrets.
- `overlays/`: Tier1/Tier2/Tier3 composition.

Primary architecture docs:
- `architecture.md`
- `docs/architecture.md`

## APIs / Contracts

- Fleet bundle contracts and Kustomize overlays are the primary deployment interfaces.
- ArgoCD-compatible folder layout for portability.

## Local Dev

```bash
make lint
make test
```

## Deployment

```bash
make deploy
```

## Runbooks

See:
- `docs/runbooks.md`
- `docs/assumptions.md`
