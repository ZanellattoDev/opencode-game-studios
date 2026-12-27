# Roblox Studio — Deprecated APIs to Avoid

Verify against `roblox-studio` `get_best_practices` before using any API on this
list or its replacement.

- `Sound`, `SoundGroup`, `SoundEffect` → Audio API (`AudioPlayer`, `AudioEmitter`, `AudioListener`, `Wire`)
- `wait()`, `spawn()`, `delay()`, `tick()` → `task.wait()`, `task.spawn()`, `task.defer()`/`task.delay()`, `os.clock()`
- `ContextActionService:BindAction()` for gameplay actions → Input Action System (`InputContext`, `InputAction`)
- `UserInputService.TouchEnabled` / `LastInputType` UI switching → `UserInputService.PreferredInput`
- `BasePart:SetNetworkOwner()` used for anti-cheat → Server Authority
- `Enum.ModelLevelOfDetail.StreamingMesh` → SLIM distant models and avatars
- `MaterialService:SetBaseMaterialOverride()`, `Terrain:SetMaterialColor()` → `Terrain:SetMaterialSlot` / custom terrain materials
- `Motor6D.C0/C1` joint edits → Avatar Joint Upgrade (AnimationConstraint joints)
- `Animate` script edits / manual `AdjustWeight` blending → Animation Graphs (`AnimationTrack:SetParameter`)
- `TeleportPartyAsync` → Party API (`Player.PartyId`, `SocialService`)
- `FieldOfView = 1` camera hack → Orthographic camera
