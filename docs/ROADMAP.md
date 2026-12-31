# Learning roadmap

Each milestone has its own issue and reviewed PR. The owner controls progression. Open each implementation issue immediately before beginning its PR; later milestones remain here as the planned backlog.

| Milestone | Learn by building | Evidence gate |
|---|---|---|
| M0 | Toolchain, test cycle, conventions | Pinned compiler, RED/GREEN, check/lint/build, CI |
| M1 | Structs, enums, ownership, typed failures, services | Boundary and property tests, exercise |
| M2 | HTTP API and JSON contracts | Typed error responses, loopback and socket smoke |
| M3 | PostgreSQL migrations and persistence | Real DB constraints, rollback, readiness |
| M4 | Tenancy and RBAC | Synthetic identity, RLS, cross-tenant denial |
| M5 | Idempotency and outbox | Transaction and retry/recovery tests |
| M6 | Telemetry and internal webhook fixture | Bounded resources and failure handling |
| M7 | API performance and resource characterization | Frozen k6 workload, latency, throughput, errors, memory, variance |

No billing, real identity, public deployment, custom cryptography, or production performance promises are in scope.

Every lesson explains what to use, why, when, alternatives, relevant engineering practices, pitfalls, and an exercise. Revisit exercises after 1, 3, 7, and 14 days.
