# gitops-fleet-deploy

Rancher Fleet GitOps source-of-truth for sovereign cloud platform clusters, infrastructure bundles, and application deployments.

## Architecture

- `clusters/`: per-region cluster registration and labels.
- `apps/`: platform service workloads.
- `bundles/`: AIDD-aligned core stack bundles mapped to fixed namespaces.
- `infra/`: networking, storage classes, observability, policy, secrets.
- `overlays/`: Tier1/Tier2/Tier3 composition.

Bundle namespace map:
- `00-platform-core` -> `nexocloud-system` (`Authentik`, `Kong`, `Hasura`, `policy-service`)
- `10-data-plane` -> `nexocloud-data` (`YugabyteDB`, `TiDB`, `ScyllaDB`, `MongoDB operators`)
- `20-streaming` -> `nexocloud-stream` (`NATS JetStream`, connector-platform, streaming-console, schema-governance)
- `30-analytics` -> `nexocloud-analytics` (`ClickHouse`; optional `Pinot`, `Druid`, `QuestDB`)
- `40-observability` -> `nexocloud-observability` (`OTel`, `VictoriaMetrics`, `Quickwit on RustFS`, `Grafana`, `Jaeger`, `OpenNMS`)
- `50-ai-fabric` -> `nexocloud-ai` (`AI Gateway`, `vLLM`, `LangGraph workers`, `Qdrant`)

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

Quick validation:

```bash
make lint
make smoke
```

## Runbooks

See:
- `docs/runbooks.md`
- `docs/assumptions.md`
