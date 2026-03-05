# Assumptions

- Fleet/Helm/Kustomize bundles are validated in mock mode unless a live Kubernetes cluster context is available.
- Tier overlays (`tier1`, `tier2`, `tier3`) are the primary policy abstraction and may be extended per region.
- Secrets are provided through SOPS/age or External Secrets; plaintext values are not committed.
