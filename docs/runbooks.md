# Runbooks

## Local Dev
- Use repo `Makefile` targets for lint/test/build/smoke.

## Deployment
- Apply Helm/Kustomize manifests via Fleet in GitOps repo.

Bundle deployment order (AIDD deterministic path):
1. `00-platform-core` (`nexocloud-system`)
2. `10-data-plane` (`nexocloud-data`)
3. `20-streaming` (`nexocloud-stream`)
4. `30-analytics` (`nexocloud-analytics`)
5. `40-observability` (`nexocloud-observability`)
6. `50-ai-fabric` (`nexocloud-ai`)
7. `infra/cert-manager` and `infra/external-secrets` (overlay prerequisites)

## Quickwit on RustFS
- RustFS object service is deployed in `nexocloud-observability`.
- Quickwit config points to `http://rustfs.nexocloud-observability.svc.cluster.local:9000`.
- Validate object path by checking Quickwit index writes in the RustFS bucket.

## Security Baseline
- Network policies are default-deny in each bundle namespace.
- Explicit policies allow:
  - intra-namespace service communication
  - trusted cross-namespace UGCP communication
  - DNS egress to `kube-system` on TCP/UDP 53

## Streaming Replacement Note
- Redpanda stack is replaced by NATS JetStream and companion services in `20-streaming`.
- Existing clients should route through NATS subjects and schema-governance APIs.

## Incident Basics
- Validate health endpoints.
- Check audit logs and event bus status.
- Fail over to mock/sandbox adapters if upstream dependencies are unavailable.
