# Lesson 0 — toolchain and the smallest executable

## What to learn
- `package.blood` describes the package, version and executable entry.
- `namespace starter_lab` groups definitions. `pub fn startup_message() -> str` is a typed, explicit public function.
- `main` declares the standard output service it needs and the I/O failure it can propagate. The pure message function has neither dependency.
- The test calls pure behavior without a network or database. Later lessons add integration tests; this unit test alone says nothing about HTTP, persistence or security.

## When and why
Separate pure computations from I/O when useful for correctness and repeatability. Use explicit service requirements instead of global state. Prefer Blood's built-in tools over invented abstractions. Pin the compiler before evaluation to avoid pre-alpha syntax drift.

## Commands
- `blood check`: check program definitions.
- `blood test`: execute relevant tests (not a substitute for checking all code).
- `blood lint`: inspect lint findings.
- `blood build`: produce native binary.
- `blood run`: build/run the entry.
- `blood --version`: confirm the exact toolchain.

Use the repository's Docker verification scripts to run these without installing the compiler on your host.

## Review and active recall
1. Without looking, explain what the package entry points to and why the pure function needs no service.
2. Change only the expected message in the test. Run verification; explain why it fails. Restore the test and prove it passes.
3. Write a second pure function that returns a constant API version for practice; add a test before implementing it. Do not merge the exercise without review.
4. Explain why merely compiling does not prove a runtime or security property.

Repeat the questions in 1, 3, 7 and 14 days instead of rereading the answer first.
