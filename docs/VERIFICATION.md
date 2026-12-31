# M0 verification evidence

Date: 2026-12-31. Local Windows 11 Docker Desktop Linux AMD64; container limited to 2 CPUs / 4 GiB, network disabled, non-root, no capabilities, no host mounts or credentials. Ubuntu 24.04 image digest is pinned in Dockerfile. Compiler 0.0.28 (#de7e0ab5, store vintage #b6a0044a), Ubuntu Clang 18.1.3.

| Gate | Result |
|---|---|
| Official release archive checksum | PASS (exact SHA-256 in Dockerfile) |
| Toolchain image build and compiler version | PASS |
| RED: startup message returned an empty string | Expected exit 1; assertion mismatch; 1 failed |
| GREEN: corrected startup message | 1 executed, 1 passed, 0 failed |
| `blood check` | PASS |
| `blood lint` | 0 findings |
| `blood build` | PASS, starter_lab.main |
| `blood run` | Exact output: blood-api-starter: learning mode |
| PowerShell and WSL Bash verification scripts | Both completed exit 0 with check/test/lint/build/output gates |
| Windows PowerShell 5.1, comma-containing checkout path | PASS with the shared verifier, no native inline shell quoting |
| Synthetic ignored .env in checkout | Absent from test image; no host mount |
| Output mutation (missing / extra terminal LF) | Each reached byte comparison with 1 unit test passed, lint 0; cmp exit 1 as expected |
| Workflow syntax | actionlint PASS; Bash scripts sh -n PASS |

Blood archive, base digest and direct apt build dependencies are version-pinned in Dockerfile. The moving Ubuntu archive may remove old package versions (build fails rather than silently upgrading) and transitive apt dependencies are not locked. This is not a bit-for-bit reproducible image.

The original M0 run was local only. The public CI workflow now runs the same verifier on GitHub-hosted Ubuntu; check the specific PR head's Actions status for independent results. No HTTP, database, security certification, production readiness or performance benchmark is claimed. The language's upstream security warnings still apply.
