# Work agreement

This is an experimental **learning** repository, not production infrastructure.

- Read the active issue and relevant ADRs before changes. Prefer the pinned Blood compiler's official documentation and language skill; do not assume syntax or APIs from another language.
- Work on one issue at a time in a branch from current main. Include what, why, when, alternatives, tradeoffs, learning objectives, test evidence and a short exercise. English docs and conventional commits.
- Never auto-merge, approve on the owner's behalf, close implementation issues prematurely, or push substantive changes directly to main. The owner reviews and merges. Use `Closes #N` in the PR body.
- Write failing behavior tests first and demonstrate expected RED then GREEN; run the entire applicable check/test/lint/build and integration suite. Missing or failed checks remain explicit.
- Use pinned versions, official package capabilities, local synthetic data, isolated containers and no secrets. No public listeners, external traffic, or production cryptography/TLS. Blood is pre-alpha.
- Prefer small, idiomatic Blood-native implementations and advance only after the preceding PR merges.
