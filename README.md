# OpenCode Game Studios

Adaptação do [Claude Code Game Studios](https://github.com/Donchitos/Claude-Code-Game-Studios) (v1.3.0, MIT) para **OpenCode**, com uma equipe adicional de **7 especialistas de Roblox Studio**.

## Conteúdo

- `skills/` — 79 skills (78 do estúdio + `game-studios`, porta de entrada)
- `agents/` — 57 agentes OpenCode (56 do estúdio + `game-studios` primary; os agentes pessoais do autor não fazem parte do pacote)
- `commands/` — 79 slash commands (`/prototype`, `/start`, `/setup-engine`, `/game-studios`, ...)
- `game-studios/` — docs, engines, genres, hooks, rules, scripts, `AGENTS.md` e `statusline.sh`, incluindo `docs/engine-reference/roblox/`
- `install.ps1` — instalador global para `~/.config/opencode`

### Especialistas de Roblox Studio

| Agente | Especialidade |
|---|---|
| `roblox-specialist` | Lead: DataModel, Luau, Server Authority, Input Action System |
| `roblox-luau-specialist` | `--!strict`, ModuleScripts, scheduler, performance |
| `roblox-replication-specialist` | Server Authority, RemoteEvents, predição, anti-cheat |
| `roblox-ui-specialist` | ScreenGui/SurfaceGui, layout responsivo, PreferredInput |
| `roblox-datastore-specialist` | DataStore, `UpdateAsync`, session lock, UserId/RTBF, leaderboards |
| `roblox-studio-mcp-specialist` | Live Studio MCP, playtest, screenshots, MicroProfiler, Open Cloud |
| `roblox-world-specialist` | ProceduralModel, Terrain, SLIM, Audio API, animações, avatares |

## Adaptações para OpenCode

- Frontmatter convertido: removidos `allowed-tools`, `argument-hint`, `user-invocable`, `tools`, `model: inherit`, `maxTurns`; agents usam `mode: subagent` + `steps`.
- `AskUserQuestion` → `question`; `Agent`/`Skill tool` → `subagent`/`skill tool`; `CLAUDE.md` → `AGENTS.md`; `CLAUDE_SKILL_DIR` e `.claude/` → caminhos absolutos.
- Hooks e `settings.json` de Claude Code não são conectados ao OpenCode (V2 usa plugins).
- `Roblox` foi adicionado a `engines.tsv`, `/setup-engine`, `docs/agent-roster.md`, `docs/effects-map.md` e `docs/workflow-catalog.yaml`.

## Instalação

```powershell
git clone https://github.com/ZanellattoDev/opencode-game-studios.git
cd opencode-game-studios
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

O `install.ps1` copia:
- `game-studios/` → `~/.config/opencode/game-studios/`
- 78 skills do estúdio → `~/.config/opencode/game-studios/skills/`
- skill `game-studios` → `~/.config/opencode/skills/game-studios/`
- `agents/*.md` → `~/.config/opencode/agents/`
- `commands/*.md` → `~/.config/opencode/commands/`

Também cria as junções sem espaços `C:/Users/Public/OpenCodeGameStudios` → `~/.config/opencode/game-studios` e `C:/Users/Public/OpenCodeAgents` → `~/.config/opencode/agents` (usadas pelas referências internas) e registra `C:/Users/Public/OpenCodeGameStudios/skills` no array `skills` de `opencode.json`. Depois, recarregue o OpenCode.

> As referências internas usam `C:/Users/Public/OpenCodeGameStudios` e `C:/Users/Public/OpenCodeAgents` para funcionar a partir de qualquer workspace sem problemas com espaços no caminho do usuário. Se essas junções não puderem ser criadas, substitua esses prefixos pelo caminho real em `~/.config/opencode/game-studios` e `~/.config/opencode/agents`.

## Uso

Selecione o agente primário **Game Studios** (ao lado do Orquestrador), ou use `@game-studios` / `/game-studios`. Para um fluxo específico, use `/prototype`, `/start`, `/setup-engine`, `/next-step` ou qualquer um dos 79 comandos.

Para código que toca APIs do Roblox, os agentes `roblox-*` exigem o MCP `roblox-studio` conectado e chamam `list_roblox_studios` → `list_roblox_skills`/`get_roblox_skill` → `get_best_practices` antes de escrever; se o Studio não estiver conectado, declaram que não foi observável.

## Créditos e licença

Baseado em [Claude Code Game Studios](https://github.com/Donchitos/Claude-Code-Game-Studios) de Donchitos, sob licença MIT (ver `LICENSE`). Adaptações para OpenCode e agentes Roblox adicionados por ZanellattoDev.
