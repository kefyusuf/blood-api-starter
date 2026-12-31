# Blood API Starter

An experimental, issue-driven backend learning project built with the Blood programming language.

> **Learning only.** Blood 0.0.28 is pre-alpha, has known ownership-checker gaps and unaudited cryptography/TLS. Do not use this repository with real credentials, customer data or a public deployment.

## Current scope

M0: a pinned compiler container and a tiny executable with an actual failing/passing test. No HTTP API, database, authentication or production claims yet.

## Start learning

Docker Desktop (Linux containers) or Docker Engine, AMD64. Installation is limited to a project-specific image; no host compiler or PATH changes.

Windows PowerShell (from this repository):
```powershell
./scripts/verify.ps1
```

Linux/WSL/Bash:
```sh
sh scripts/verify.sh
```

The first build downloads the pinned official release and explicitly versioned Ubuntu build packages. The Docker build context allows only the Dockerfile, named Blood source files and the verifier; it excludes ignored local files. The test container has no network, no published ports and no host mounts or credentials. Compiler caches and built binaries are disposable. The image retains the two learning source files.

Verification runs `blood check`, `blood test`, `blood lint`, `blood build`, and compares the executable's exact output bytes.

- [Learning roadmap](docs/ROADMAP.md)
- [Lesson 0](docs/lessons/00-toolchain.md)
- [ADR 001](docs/adr/001-experimental-blood-native.md)
- [Verification evidence](docs/VERIFICATION.md)
- [Review agreements](AGENTS.md)

Public GitHub Actions executes the same verification on standard hosted Ubuntu runners. No self-hosted runners, deployment or paid larger runners. Changes are proposed through small PRs for owner review. No automated merges.
