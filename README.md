# gitops-fleet-deploy

Rancher Fleet GitOps source-of-truth for sovereign cloud platform clusters, infrastructure bundles, and application deployments.

## Architecture

- `clusters/`: per-region cluster registration and labels.
- `apps/`: platform service workloads.
- `bundles/`: AIDD-aligned core stack bundles mapped to fixed namespaces.
- `infra/`: networking, storage classes, observability, policy, secrets.
- `overlays/`: Tier1/Tier2/Tier3 composition.

Bundle namespace map:
- `00-platform-core` -> `nexocloud-system` (external `NVUTO Auth`, `Kong`, `Hasura`, `policy-service`)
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
- Rancher Fleet-native folder layout.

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

## Identity cutover

All three tiers use the shared NVUTO Auth issuer under StratoID governance. This branch removes the in-cluster Helm release from desired state. Do not reconcile it until every client of the old release has moved and a verified NVUTO-only recovery build is available. Fleet pruning can remove the old release.

Before reconciliation, generate the required public ConfigMap with the reviewed HTTPS issuer origin and Hasura API audience. The generator writes to stdout. No deployment or secret change occurs.

```sh
python3 scripts/nvuto_hasura.py "$NVUTO_ISSUER_URL" "$HASURA_AUDIENCE" > nvuto-auth-hasura.json
```

Review and provision the generated ConfigMap in nexocloud-system through the environment's configuration manager. Ensure DNS, CA trust and egress to the exact issuer are available. Restart Hasura on issuer configuration changes. Verify signed access tokens contain the approved Hasura role and tenant claims. Test wrong issuer, wrong audience, revoked account and cross-tenant rejection before accepting traffic. The ConfigMap cannot supply missing claims or enforce revocation by itself. Keep network policy restrictive.

If a check fails, stop promotion. Recover from a verified NVUTO Auth image and state that preserve suspensions. Never add a second signing authority. Keep an audited offline backup until retention and recovery requirements are satisfied.
