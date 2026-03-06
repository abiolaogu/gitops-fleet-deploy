# NexoCloud Bundle Map

AIDD-aligned deterministic bundle ordering for Fleet/Kustomize overlays.

## Bundle Order

1. `00-platform-core` (`nexocloud-system`)
2. `10-data-plane` (`nexocloud-data`)
3. `20-streaming` (`nexocloud-stream`)
4. `30-analytics` (`nexocloud-analytics`)
5. `40-observability` (`nexocloud-observability`)
6. `50-ai-fabric` (`nexocloud-ai`)

## Notes

- Streaming is NATS JetStream-based (Redpanda replaced).
- Quickwit persists via RustFS S3 endpoint in `40-observability`.
- Default deny network policy is applied per namespace bundle.
- Tier overlays include all bundle directories for deterministic expansion.
