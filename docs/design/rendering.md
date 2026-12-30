# What this archetype renders

This archetype renders a basic Rust service: Axum, in a Cargo workspace with a binary crate, a core crate and an xtask, with CI workflows and platform manifests,
and no domain. This page states what every render guarantees. Each claim below is an anchor that a
proof in `proofs/basic_service.prova.lua` covers, and CI runs `prova attest` (every claim proven)
and `prova specs backfill` (every proof backed by a claim).

The platform standards the rendered service meets at runtime (the environment contract, health,
metrics, structured logs, CI parity) are the `prova-p6m-standards` package's claims, held by
`proofs/standards.prova.lua`. They aren't restated here.

<!-- claim: bootable-layout -->
A render lays out a bootable service in a Cargo workspace named for the project: the binary crate
(entry point, CLI, settings, telemetry), the core crate (routes, handlers, settings, errors), the
xtask crate, the build workflow and both Dockerfiles.
It renders no domain: no entity scaffold, no persistence crate, no migrations and no resource library code.

<!-- claim: fully-rendered -->
No template marker survives a render, in any file or path.

<!-- claim: manifests-parse -->
Every Kubernetes manifest under `.platform/kubernetes`, and every workflow under
`.github/workflows`, parses as YAML.
