# Learning roadmap

Each milestone has its own issue and reviewed PR. The owner controls progression. All milestone issues are opened up front as the ordered backlog. Implement one issue at a time and start the next only after the preceding PR has been reviewed and merged by the owner.

| Milestone / issue | Learn by building | Evidence gate |
|---|---|---|
| M0 ([#1](https://github.com/kefyusuf/blood-api-starter/issues/1)) | Toolchain, test cycle, conventions | Pinned compiler, RED/GREEN, check/lint/build, CI |
| M1 ([#3](https://github.com/kefyusuf/blood-api-starter/issues/3)) | Structs, enums, ownership, typed failures, services | Boundary and property tests, exercise |
| M2 ([#4](https://github.com/kefyusuf/blood-api-starter/issues/4)) | HTTP API and JSON contracts | Typed error responses, loopback and socket smoke |
| M3 ([#5](https://github.com/kefyusuf/blood-api-starter/issues/5)) | PostgreSQL migrations and persistence | Real DB constraints, rollback, readiness |
| M4 ([#6](https://github.com/kefyusuf/blood-api-starter/issues/6)) | Tenancy and RBAC | Synthetic identity, RLS, cross-tenant denial |
| M5 ([#7](https://github.com/kefyusuf/blood-api-starter/issues/7)) | Idempotency and outbox | Transaction and retry/recovery tests |
| M6 ([#8](https://github.com/kefyusuf/blood-api-starter/issues/8)) | Telemetry and internal webhook fixture | Bounded resources and failure handling |
| M7 ([#9](https://github.com/kefyusuf/blood-api-starter/issues/9)) | API performance and resource characterization | Frozen k6 workload, latency, throughput, errors, memory, variance |

No billing, real identity, public deployment, custom cryptography, or production performance promises are in scope.

Every lesson explains what to use, why, when, alternatives, relevant engineering practices, pitfalls, and an exercise. Revisit exercises after 1, 3, 7, and 14 days.
