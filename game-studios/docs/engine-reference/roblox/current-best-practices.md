# Roblox Studio — Current Best Practices

Starting checklist captured at install time. **Always verify with the
`roblox-studio` MCP `get_best_practices` tool before writing engine API code:**
Roblox is a live platform and this file can go stale.

| Use this | Instead of |
| --- | --- |
| Server Authority (server-run game with client prediction) | `BasePart:SetNetworkOwner()` for anti-cheat, client-side speed/teleport checks |
| Input Action System (`InputContext`, `InputAction`) | `ContextActionService:BindAction()`, `UserInputService.InputBegan` for gameplay actions |
| `Player.Presence` (wait for players to load) | Starting rounds/timers/tutorials on `Players.PlayerAdded` or client `game:IsLoaded()` |
| Avatar Joint Upgrade (AnimationConstraint joints) | `Motor6D.C0/C1` joint edits, `IsA("Motor6D")` checks |
| TextService filtering for signs and pet names | Unfiltered player text, unlimited sign/name edits |
| Orthographic camera for 2D/isometric/top-down | `FieldOfView = 1` with camera pushed far away |
| Custom terrain materials (`Terrain:SetMaterialSlot`) | `MaterialService:SetBaseMaterialOverride()`, `Terrain:SetMaterialColor()` |
| OrderedDataStore friends/global leaderboards | Custom global leaderboard boards, per-friend `GetAsync` reads |
| Animation Graphs (`AnimationTrack:SetParameter`) | Blending tracks with `AdjustWeight`, `Animate` script edits |
| ProceduralModel | One-off part-placing loops, rebuilding a model for each size |
| SLIM distant models and avatars | `Enum.ModelLevelOfDetail.StreamingMesh` |
| User IDs in data store keys (RTBF automation) | Keys built from names or random IDs, one shared key for many players |
| Character Controller Library (Luau abilities) | `Humanoid.WalkSpeed`/`JumpPower` tweaks, `Humanoid:ChangeState()` movement hacks |
| `UserInputService.PreferredInput` for prompts/UI | `TouchEnabled` mobile checks, `LastInputType` UI switching |
| Party API (`Player.PartyId`, `SocialService`) | Deprecated `TeleportPartyAsync`, grouping players by friends |
| Audio API (`AudioPlayer`, `AudioEmitter`, `AudioListener`, `Wire`) | `Sound`, `SoundGroup`, `SoundEffect` |
| PolicyService odds for paid random items | Paid eggs with no PolicyService check, rarity tiers without % odds |
