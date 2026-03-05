# Architecture

```mermaid
flowchart TB
  repo[gitops-fleet-deploy]
  repo --> clusters[clusters by region tier]
  repo --> infra[shared infra bundles]
  repo --> apps[platform apps]
  repo --> overlays[tier overlays]
  fleet[Rancher Fleet] --> clusters
  fleet --> infra
  fleet --> apps
  overlays --> fleet
```

Deployment precedence:
1. Cluster labels (`nexo.io/tier`, `nexo.io/region`, `nexo.io/provider`)
2. Fleet target customizations
3. Tier overlays
4. Region-local value files
