#!/usr/bin/env bash
set -euo pipefail
for f in \
  fleet.yaml \
  overlays/tier1/kustomization.yaml \
  overlays/tier2/kustomization.yaml \
  overlays/tier3/kustomization.yaml \
  infra/cert-manager/helmrelease.yaml \
  infra/external-secrets/helmrelease.yaml \
  bundles/00-platform-core/kustomization.yaml \
  bundles/00-platform-core/networkpolicy.yaml \
  bundles/00-platform-core/authentik.yaml \
  bundles/00-platform-core/kong.yaml \
  bundles/00-platform-core/hasura.yaml \
  bundles/00-platform-core/policy-engine.yaml \
  bundles/10-data-plane/kustomization.yaml \
  bundles/10-data-plane/networkpolicy.yaml \
  bundles/10-data-plane/operators.yaml \
  bundles/10-data-plane/sample-clusters.yaml \
  bundles/20-streaming/kustomization.yaml \
  bundles/20-streaming/networkpolicy.yaml \
  bundles/20-streaming/nats.yaml \
  bundles/20-streaming/streaming-services.yaml \
  bundles/30-analytics/kustomization.yaml \
  bundles/30-analytics/networkpolicy.yaml \
  bundles/30-analytics/clickhouse.yaml \
  bundles/40-observability/kustomization.yaml \
  bundles/40-observability/networkpolicy.yaml \
  bundles/40-observability/rustfs.yaml \
  bundles/40-observability/quickwit.yaml \
  bundles/40-observability/vm-grafana-jaeger.yaml \
  bundles/40-observability/opennms.yaml \
  bundles/50-ai-fabric/kustomization.yaml \
  bundles/50-ai-fabric/networkpolicy.yaml \
  bundles/50-ai-fabric/ai-gateway.yaml \
  bundles/50-ai-fabric/vllm.yaml \
  bundles/50-ai-fabric/langgraph.yaml \
  bundles/50-ai-fabric/qdrant.yaml \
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
