#!/usr/bin/env bash
set -euo pipefail
for f in \
  fleet.yaml \
  overlays/tier1/kustomization.yaml \
  overlays/tier2/kustomization.yaml \
  overlays/tier3/kustomization.yaml \
  apps/hyperscaler-service-catalog/deployment.yaml \
  apps/provider-federation-hub/deployment.yaml \
  apps/autonomous-ops-platform/deployment.yaml \
  apps/edge-cloud-platform/deployment.yaml \
  apps/business-activation-platform/deployment.yaml \
  apps/developer-cloud-platform/deployment.yaml \
  apps/global-control-plane/deployment.yaml \
  apps/compute-platform/deployment.yaml \
  apps/storage-platform/deployment.yaml \
  apps/database-platform/deployment.yaml \
  apps/network-platform/deployment.yaml \
  apps/marketplace/deployment.yaml \
  apps/observability-platform/deployment.yaml \
  apps/security-platform/deployment.yaml; do
  test -f "$f"
done
echo "GitOps smoke tests passed"
