--- Render-verification suite for the Rust basic service archetype: the render lays out a bootable
--- service with no domain, leaves no template marker behind, and its manifests parse.
---
--- Each test covers a claim in docs/design/rendering.md; `prova attest` holds every claim to a proof
--- that ran, and `prova specs backfill` holds every proof here to a claim. The paths are BUILT from
--- the spec's identity, never spelled by hand, so a renamed project moves them with it.
---
--- The BEHAVIORAL bar (the platform env contract, health, metrics, structured logs, CI parity)
--- lives in proofs/standards.prova.lua. Nothing here builds or boots, so it needs no docker.

local p6m = require("p6m")

local DOC = "docs/design/rendering.md#"

-- Two name shapes: casing bugs only show on the multi-word one.
for _, project in ipairs({ "example-service", "user-details-service" }) do
  local s = p6m.spec{
    language = "rust", shape = "basic",
    project = project, solution = "acme-platform", registry = "ghcr.io/acme",
  }
  local crate = "crates/" .. s.id.project_snake
  archetect.verify(p6m.render(s), {
    name = s.label .. ":render",
    project_dir = s.project_dir,
    expected_files = {
      "Cargo.toml",
      ".justfile",
      "Tiltfile",
      "README.md",
      "xtask/Cargo.toml",
      "xtask/src/main.rs",
      crate .. "_bin/Cargo.toml",
      crate .. "_bin/src/main.rs",
      crate .. "_bin/src/cli.rs",
      crate .. "_bin/src/settings.rs",
      crate .. "_bin/src/otel.rs",
      crate .. "_core/Cargo.toml",
      crate .. "_core/src/lib.rs",
      crate .. "_core/src/routes.rs",
      crate .. "_core/src/handlers.rs",
      crate .. "_core/src/settings.rs",
      crate .. "_core/src/error.rs",
      ".github/workflows/build.yaml",
      ".platform/docker/local/Dockerfile",
      ".platform/docker/prd/Dockerfile",
    },
    -- A basic service has no domain: no entity scaffold, no persistence, no resource code.
    absent_files = {
      crate .. "_persistence/Cargo.toml",
      crate .. "_core/src/domain.rs",
      "migrations",
      crate .. "_core/src/cache.rs",
      crate .. "_core/src/messaging.rs",
    },
    yaml_globs = { ".platform/kubernetes/**/*.yaml", ".github/workflows/*.yaml" },
    covers = {
      layout = DOC .. "bootable-layout",
      fully_rendered = DOC .. "fully-rendered",
      yaml = DOC .. "manifests-parse",
    },
  })
end
