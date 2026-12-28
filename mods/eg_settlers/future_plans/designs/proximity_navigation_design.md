# Evergrowth Villages: Proximity-Based NPC Navigation

This document proposes optional A* navigation for visible settler commutes. The current `navigate_to()` calls `safe_teleport()` and schedule transitions also teleport directly. Keep this behavior as the default until in-game testing establishes the cost and reliability of walking.

This plan revises the navigation approach described in [npc_schedules_design.md](npc_schedules_design.md) by adding a proximity gate, a search budget and explicit arrival handling.

---

## 1. Movement Modes

Expose the following proposed server settings through `settingtypes.txt`.

| Setting | Proposed default | Purpose |
|---|---|---|
| `eg_settlers_navigation_mode` | `teleport` | Select `teleport` or `proximity_astar`. |
| `eg_settlers_navigation_radius` | `32` | Activate walking when any connected player is within this many blocks of the settler. |
| `eg_settlers_navigation_exit_radius` | `48` | Release proximity navigation after all players move beyond this distance. |
| `eg_settlers_path_searches_per_second` | `2` | Limit engine path searches across all settlers. |

These values are starting points for testing. Validate positive radii and budgets, and require the exit radius to be at least the activation radius. Document the settings as server-side controls. Defer an unrestricted A* mode unless testing identifies a use for it.

## 2. Schedule Integration

1. Keep schedule selection and destination assignment independent of movement mode.
2. Route home, work and social transitions through a common movement request in `npc/npc_behavior.lua`. Include wake-up and activation paths that currently call `safe_teleport()` directly.
3. In teleport mode, preserve the existing behavior.
4. In proximity mode, request a route only for settlers near a connected player. Outside the radius, retain inexpensive schedule placement.
5. Begin bed alignment and sleeping only after arrival at the bed. Cancel obsolete movement when the schedule changes, the NPC is relocated or combat takes over.

Guard combat and ordinary local wandering remain under their existing behavior. Consider patrol routes separately after commute navigation is tested.

## 3. Proximity & Search Budget

Check distance to all connected players periodically, initially every 1–2 seconds. Use separate activation and exit radii to prevent repeated mode changes near the boundary. Distance is a visibility approximation and does not account for walls or terrain.

Queue searches on destination changes or confirmed route failure. Process the queue within the global search budget, discard stale requests and stagger retries. Avoid loading large areas just to compute a route. Do not start searches for inactive entities or unavailable terrain.

When a walking settler leaves the exit radius, allow a short route to finish or use schedule placement after confirming no player is nearby. If a player approaches while a search is queued, keep the settler in place until the route is available where practical.

## 4. Waypoint Navigation

Use [companion navigation](../../../eg_companions/behavior.lua) as a reference for `minetest.find_path(start, goal, 100, 1, 3, "A*_noprefetch")` and waypoint following. Keep the implementation inside `eg_settlers` so it does not depend on the companion mod.

- Resolve a standing destination with `get_walkable_goal()` and normalize the start to standing-node coordinates.
- Cache the returned waypoints and follow them through the entity step handler using walking speed and animation.
- Open required doors or gates where supported and track which ones the settler opened. Restore them when safe, including on interruption.
- Track progress over time. Bound retries for blocked paths and use `safe_teleport()` as the final recovery.
- Avoid teleporting within view when possible. If no route exists near a player, pause and retry before applying the recovery policy.
- Clear waypoint and timer state on arrival, phase change, combat and relocation. Avoid persisting transient paths across unloads.

## 5. Risks & Tradeoffs

| Risk | Mitigation |
|---|---|
| Many settlers depart together | Global search budget and staggered requests. |
| NPCs stick at doors, stairs or obstacles | Progress checks, limited retries and recovery. |
| Visible teleport at the radius boundary | Hysteresis and deferred placement where practical. |
| Sleep starts before arrival | Explicit arrival handling before bed alignment. |
| Multiplayer players observe conflicting transitions | Evaluate proximity against every connected player. |
| Unloaded terrain or long searches | Skip unavailable routes and retain schedule recovery. |

## 6. Implementation & Verification

- [ ] Add settings and validate defaults while preserving teleport mode.
- [ ] Add proximity checks and a bounded search queue.
- [ ] Implement waypoint following, door cleanup and stuck recovery.
- [ ] Integrate schedule transitions and bed arrival; remove direct teleports from the normal nearby commute flow.
- [ ] Test mode changes, multiple players, blocked routes, doors, stairs, combat interruption and unload/reload.
- [ ] Compare server step time, search duration, queue delay and recovery frequency in small and large settlements against teleport mode.
- [ ] Tune defaults from measurements and document the settings before considering a default change.
