# ADR 001: Blood-native experimental API learning lab

Status: Proposed for review

## Context
The goal is to learn Blood's ownership, explicit service dependencies, typed failures, and deterministic testing through progressively more realistic backend engineering tasks. Blood is a pre-alpha language; its ecosystem and APIs are still changing.

## Decision
Pin Blood 0.0.28 and use first-party packages when verified. Begin with an isolated Linux AMD64 Docker toolchain, followed by pure domain code, typed HTTP, then PostgreSQL. Introduce tenant boundaries, idempotency, outbox events and observability only after their prerequisites have evidence. Use bounded, synthetic k6 workloads to characterize the final example. No external service integration by default.

## Alternatives
- Build a complete SaaS starter immediately: broad coverage, but excessive risk and poor learning progression.
- Create unrelated exercises only: easy to demonstrate syntax, but no coherent backend architecture.
- Choose incremental vertical slices: recommended; each lesson has one observable goal, tests, and a reviewable change.

## Consequences and safety
No compatibility guarantee exists before 1.0; upstream describes ownership gaps and unaudited crypto/TLS. A pinned version reduces drift, not risk. The release hash verifies artifact identity, not trustworthiness. Docker is an isolation aid, not a proven sandbox. No public deployment, real credentials or customer data. A future upgrade requires explicit evidence and a reviewed PR.

## Sources
- [Blood 0.0.28 release](https://github.com/anomalyco/blood/releases/tag/v0.0.28)
- [Language README](https://github.com/anomalyco/blood/blob/v0.0.28/README.md)
- [Packages](https://github.com/anomalyco/blood/blob/v0.0.28/pkg/README.md)
- [Security scope](https://github.com/anomalyco/blood/blob/v0.0.28/.github/SECURITY.md)
