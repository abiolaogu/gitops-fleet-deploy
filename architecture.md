# Architecture

```mermaid
flowchart TB
  repo[gitops-fleet-deploy]
  repo --> clusters[clusters by region tier]
  repo --> bundles[six core bundles]
  repo --> infra[shared infra bundles]
  repo --> apps[platform apps]
  repo --> overlays[tier overlays]
  fleet[Rancher Fleet] --> clusters
  fleet --> bundles
  fleet --> infra
  fleet --> apps
  overlays --> fleet
```

Deployment precedence:
1. Cluster labels (`nexo.io/tier`, `nexo.io/region`, `nexo.io/provider`)
2. Fleet target customizations
3. Tier overlays
4. Region-local value files

## Bundle Mapping

- `00-platform-core` (`nexocloud-system`): NVUTO Auth (external issuer), Kong, Hasura, policy service.
- `10-data-plane` (`nexocloud-data`): YugabyteDB/TiDB, ScyllaDB, MongoDB operators.
- `20-streaming` (`nexocloud-stream`): NATS JetStream platform replacing Redpanda ecosystem.
- `30-analytics` (`nexocloud-analytics`): ClickHouse with optional Pinot/Druid/QuestDB overlays.
- `40-observability` (`nexocloud-observability`): OTel, VictoriaMetrics, Quickwit, Grafana, Jaeger, OpenNMS.
- `50-ai-fabric` (`nexocloud-ai`): AI gateway, vLLM, LangGraph workers, Qdrant.

Quickwit persistence is pinned to RustFS S3-compatible object storage in `bundles/40-observability/rustfs.yaml` and `bundles/40-observability/quickwit.yaml`.
