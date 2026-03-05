# Architecture

This repository's primary architecture source is `/gitops-fleet-deploy/architecture.md`.

Platform-level architecture, region federation, and provisioning flow diagrams are in `/docs/global-architecture.md`.

## AIDD Alignment

- Architecture-first boundaries and API contracts are documented before implementation.
- GitOps/IaC-first deployment paths are captured in repo manifests and the Fleet repo.
- Defense-in-depth controls include RBAC, NetworkPolicy, and secret management patterns.
- Deterministic delivery uses pinned dependencies, CI checks, and reproducible Make targets.
