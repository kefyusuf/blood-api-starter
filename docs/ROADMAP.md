# Learning roadmap

Each milestone has its own issue and reviewed PR. The owner controls progression. All milestone issues are opened up front as the ordered backlog. Follow the order in the table (including inserted milestones), not numeric issue order. Implement one issue at a time and start the next only after the preceding PR has been reviewed and merged by the owner.

| Milestone / issue | Learn by building | Evidence gate |
|---|---|---|
| M0 ([#1](https://github.com/kefyusuf/blood-api-starter/issues/1)) | Toolchain, test cycle, conventions | Pinned compiler, RED/GREEN, check/lint/build, CI |
| M1 ([#3](https://github.com/kefyusuf/blood-api-starter/issues/3)) | Structs, enums, ownership, typed failures, services | Boundary and property tests, exercise |
| M2 ([#4](https://github.com/kefyusuf/blood-api-starter/issues/4)) | HTTP API and JSON contracts | Typed error responses, loopback and socket smoke |
| M3 ([#5](https://github.com/kefyusuf/blood-api-starter/issues/5)) | PostgreSQL migrations and persistence | Real DB constraints, rollback, readiness |
| M4 ([#6](https://github.com/kefyusuf/blood-api-starter/issues/6)) | Tenancy and RBAC | Synthetic identity, RLS, cross-tenant denial |
| M4a ([#10](https://github.com/kefyusuf/blood-api-starter/issues/10)) | Registration, login, logout and session lifecycle | Synthetic accounts; expiry, revocation, authentication and authorization tests |
| M4b ([#11](https://github.com/kefyusuf/blood-api-starter/issues/11)) | Redis/Valkey, cache-aside and shared rate limits | Tenant isolation, TTL, invalidation, atomic limits and outage behavior |
| M5 ([#7](https://github.com/kefyusuf/blood-api-starter/issues/7)) | Idempotency and outbox | Transaction and retry/recovery tests |
| M6 ([#8](https://github.com/kefyusuf/blood-api-starter/issues/8)) | OpenTelemetry, Prometheus, Grafana, Loki, Tempo and internal webhook | Correlation, bounded resources and failure handling |
| M6a ([#12](https://github.com/kefyusuf/blood-api-starter/issues/12)) | Two API replicas; HAProxy/Nginx and Traefik comparison | Distribution, readiness, failover, consistent sessions and safe retries |
| M7 ([#9](https://github.com/kefyusuf/blood-api-starter/issues/9)) | API performance and resource characterization | Frozen k6 workload; one vs. two replicas, latency, throughput, errors, memory, variance |

## Advanced learning labs (opt-in)

The following stages extend the core without introducing mandatory services. Use one compatible, bounded profile for a lab; stop/clean it up before switching alternatives. The sequence is a review order, not a claim that all technologies belong in one deployed architecture. Unsupported features are documented or moved into a separate verified adapter only after an ADR. A reference-only explanation is not an implemented or tested integration.

| Milestone / issue | Learn by building | Evidence gate |
|---|---|---|
| M8 ([#13](https://github.com/kefyusuf/blood-api-starter/issues/13)) | NATS JetStream, RabbitMQ, Kafka and Pulsar alternatives | Same event contract, redelivery/replay and resource tradeoffs |
| M9 ([#14](https://github.com/kefyusuf/blood-api-starter/issues/14)) | Debezium CDC + Kafka | Logical replication, offset recovery, lag and outbox parity |
| M10 ([#15](https://github.com/kefyusuf/blood-api-starter/issues/15)) | ClickHouse analytics; MariaDB, MongoDB, Neo4j, Cassandra exercises | Workload-specific models, constraints, equivalent results and operational cost |
| M11 ([#16](https://github.com/kefyusuf/blood-api-starter/issues/16)) | Keycloak/Authentik; APISIX, Kong and Tyk gateway alternatives | OIDC, authorization, quotas and gateway bypass prevention |
| M12 ([#17](https://github.com/kefyusuf/blood-api-starter/issues/17)) | gRPC/Protobuf; Go/Gin, FastAPI, Spring Boot, Quarkus, NestJS, Express comparison | Actual REST/RPC interop, deadlines, versioning and same-contract fixtures |
| M13 ([#18](https://github.com/kefyusuf/blood-api-starter/issues/18)) | Alloy, Jaeger, OpenSearch and Uptime Kuma alternatives | Telemetry correlation, alert recovery, retention and overhead |
| M14 ([#19](https://github.com/kefyusuf/blood-api-starter/issues/19)) | Podman, Kubernetes/k3s, Coolify/Dokploy evaluation | Local deployment, probes, rollout/rollback and isolation |
| M15 ([#20](https://github.com/kefyusuf/blood-api-starter/issues/20)) | Operational readiness, security and release evidence | Threat model, OWASP control mapping, backup/restore, SLO and supply-chain checks |
| M16 ([#21](https://github.com/kefyusuf/blood-api-starter/issues/21)) | Optional AI engineering integration and evaluation | Frozen synthetic dataset, deterministic baseline, read-only tools and explicit limitations |

## Architecture and learning principles

- The primary application remains Blood-native where supported: modular domain/use-case boundaries, REST, PostgreSQL as transactional authority, Redis or Valkey only for justified cache/shared state, one proxy, and vendor-neutral telemetry. Do not add microservices, brokers or alternate stores just to increase technology count.
- Use Docker Compose profiles (https://docs.docker.com/compose/how-tos/profiles/) or isolated, resource-limited lab environments. Maintain an explicit comparison record for each alternative: what/why/when/when not, constraints, supported versions, licensing, evidence, cost, cleanup. Run only needed profiles; default CI remains small. The applicable integration suite is mandatory for the PR implementing that lab.
- gRPC is a transport/RPC approach, not an identity provider or gateway. Debezium is CDC, not a general-purpose broker; Redis/Valkey are not equivalent to persistent event systems. Loki/OpenSearch, Tempo/Jaeger, Prometheus and Grafana serve distinct observability purposes. Frameworks in other languages are comparison or adapter examples, not Blood dependencies.
- Use OpenAPI, versioned event contracts, OWASP ASVS/API Security requirements where relevant, ADRs, reproducible testing, least privilege and documented reliability tradeoffs. DDD and EDA are design approaches; do not claim compliance or production readiness without evidence.
- AI engineering beyond the integration/evaluation exercise is a separate curriculum, not a reason to turn the backend into a deep-learning framework.

No billing, real user identities or credentials, public deployment, custom cryptography, or production performance promises are in scope. Authentication uses synthetic accounts and maintained, vetted components or a documented capability blocker; no production authentication claim.

Every lesson explains what to use, why, when, alternatives, relevant engineering practices, pitfalls, and an exercise. Revisit exercises after 1, 3, 7, and 14 days.
