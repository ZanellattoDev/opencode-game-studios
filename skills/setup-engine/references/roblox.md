# /setup-engine — Roblox Studio (Luau)

> Part of `/setup-engine`. `SKILL.md` names when to read this file; the settings it
> resolved and the rules under its later headings still apply here.

Read when the engine is **Roblox** (`/setup-engine roblox` or Roblox detected from
`default.project.json` / `*.rbxl` / `*.rbxlx`). It replaces Sections 3, 5, 7 and
7.5's generic engine lookup with Roblox-specific values; Sections 4, 5.5, 8, 9,
10, 11 and 12 still apply.

## R1. Engine identity and version

Roblox Studio has no separately pinned editor version in `project.yaml`: the
platform is live service. Set:

```yaml
engine:
  name: Roblox
  version: "Studio (live platform)"
  code_root: src
  test_root: tests
  asset_root: assets
```

If a `roblox-studio` MCP connection is available, call `list_roblox_studios` for
connected instances and `get_best_practices` for the current API guidance. If no
Studio is connected, say so plainly — never claim Studio state was observed.

## R2. Primary specialist and agent set

Primary engine specialist: `roblox-specialist` (`<engine>-specialist` derived from
`engine.name: Roblox`). Sub-specialists:

- `roblox-luau-specialist` — `--!strict` Luau, ModuleScripts, performance
- `roblox-replication-specialist` — Server Authority, remotes, anti-cheat
- `roblox-ui-specialist` — ScreenGui/SurfaceGui, responsive UI, Input Action System
- `roblox-datastore-specialist` — DataStore, session locking, UserId keys, leaderboards
- `roblox-studio-mcp-specialist` — live Studio MCP operations and playtests
- `roblox-world-specialist` — Workspace, ProceduralModel, terrain, audio, animation

Do not add a version-awareness block to agent files that claims a pinned Studio
version: Roblox APIs change on a live platform, so agents must consult
`get_best_practices` and `list_roblox_skills` before writing API code.

## R3. Project layout and commands

- Code root `src/` for a Rojo-style project (`default.project.json` maps `src/`
  into `ReplicatedStorage`, `ServerScriptService`, `StarterPlayerScripts`, etc.)
- Tests under `tests/` (Luau unit tests via `rbx-unit-test` in Studio)
- Assets under `assets/` (imported into Roblox via Studio/Open Cloud)
- Commands in `engines.tsv` are `-` for Roblox: run, test and observe through a
  connected Roblox Studio instance, not a CLI build command. Read `commands.*`
  from `project.yaml` if the user set their own (e.g. `rojo build`).

## R4. Reference docs

Read `docs/engine-reference/roblox/current-best-practices.md` and
`docs/engine-reference/roblox/deprecated-apis.md` as a starting checklist, then
verify with the `roblox-studio` MCP `get_best_practices` tool before relying on
any engine API.
