# Acoustic system summary and maintenance

## Summary

The engine uses two propagation tiers. Frequent world sounds such as footsteps use a direct tile ray with cached room, wall, and door transmission. Their transmission gain has a 0.90 floor; item pickup, drop, equip, and hit sounds use a 0.98 floor so routine samples retain their authored attack and detail. Room gain, reflection, and listener reverb still apply. Weapon reports, weapon tails, and explosions use the room graph for winding routes and vertical links, with full frequency-dependent attenuation. Sound datums are cloned before acoustic edits so one listener's settings do not leak to another. Filled and empty container handling sounds use the same item profile.

The graph uses a bounded binary-heap search ordered by route length and then by the event's weighted band quality. Each turf is settled once, so loops cannot repeatedly expand nodes. Boundary transmission and room profiles are cached and invalidated when relevant geometry or blockers change. Full graph snapshots are reused during the same tick and capped at eight entries; routine direct rays have a separate same-tick cache capped at 256 routes. Generated-map sources fall back to inspecting only turfs within the sound radius when the spatial index returns no listeners. Spatial world-sound and explosion listener discovery no longer walks the global player list.

## Maintaining map coverage

- Call `GLOB.acoustic_system.assign_room_profiles(turfs)` after a generated map has finished placing its final turfs, doors, and structures. Pass the exact generated footprint so the room flood cannot absorb adjacent live-map tiles.
- Keep `acoustic_auto_profile` set on generated turfs that need automatic inference. The lazy-template, map-template, and reservation loading paths currently set it and assign profiles after placement.
- Use `set_acoustic_room_profile()` on a turf or area when a map needs an authored room class. Per-turf values override the area's value. Do not write inferred settings back to a shared area's `sound_environment`: one area may contain several separate rooms.
- If a new generator bypasses those loading paths, add the assignment call at its final geometry-ready point. Assignment before walls and doors are placed produces incorrect room boundaries.

## Tuning room and event behavior

- Add room classes under `/datum/acoustic_room_profile` in `code/datums/acoustic_system.dm`. The geometry classifier is `assign_automatic_room_profile()`; explicit profile paths take priority over inference.
- Adjust room reverb, `room_level_gain`, `reflection_gain`, band transmission, and optional fallback tail on the room profile. `custom_sound_environment` must contain the BYOND environment values in the same order and count as the established sound API.
- Add event classes under `/datum/acoustic_event_profile`. Assign near/mid/far and indoor/outdoor/occluded samples there. Selection priority is occlusion, listener-room context, then distance tier; an unset variant falls through to the event's base sample.
- Event profiles have optional small/medium/large tail slots. The explosion hook currently classifies blast severity and layers the existing distant blast samples as provisional endings. Add authored `small.ogg`, `medium.ogg`, and `large.ogg` files under `sound/effects/explosion/tails`, then update the profile paths. `get_event_size_tail()` centralizes sample, volume, and range selection.
- For weapon reports, a configured weapon tail is preferred. The room tail is the fallback and is played alongside the report for the punchier transient requested for this system.
- Keep distance attenuation based on acoustic route length. Use geometric distance only for spatial direction and pressure's near-source exception.

## Keeping caches correct

- Any change to a turf's density, opacity, profile, transmission, or vertical-link flag must invalidate acoustic data with `GLOB.acoustic_system.invalidate_turf(turf)`.
- Movable blockers with custom transmission must be initialized with the existing blocker signals, or explicitly invalidate both their old and new turf when moved. Add the same treatment for any new blocker type that changes sound passage.
- When changing profile assignment or invalidation, preserve region-wide invalidation: a single wall change can split or join an entire cached room.
- When replacing turfs, preserve generated-profile state if the replacement remains part of the same generated map, and clear stale profile caches through the existing turf-change hook.

## Profiling and debugging

Use the admin verb **Acoustic Search Stats** after reproducing a representative busy scene. It reports full graph work, snapshot cache hits, direct-ray cache hits, and automatic room assignments. Use **Trace Acoustic Path** to inspect route length, transmission by band, selected room profiles, event gain, and the route overlay. **Inspect Acoustic Event** reports the profile's propagation tier and size-tail assignments.

Tune performance only after collecting those counters under comparable scenes. A rising cap-hit count can truncate propagation; a high average expansion count points to graph work. Generated-map turf scanning is only used when the spatial index returns no clients, and only within the sound radius. Lowering the expansion cap can reduce time dilation but can also make distant or winding routes inaudible, so verify representative routes after any cap change. Do not treat compilation or static review as a runtime profile.

## Current limits

- Room inference is geometric and intentionally coarse; unusual layouts may need an explicit profile.
- Direct propagation follows one tile ray and does not model sound bending around obstacles. Full graph propagation models shortest route length and frequency-weighted quality, but remains a bounded grid approximation rather than continuous 3D diffraction.
- Explosion tails currently reuse existing distant blast samples; purpose-recorded intensity tails remain an asset task.
- The counters are cumulative for the round and do not yet provide per-event timing or a reset window.
- This maintenance pass was reviewed statically. No compile, runtime, or performance benchmark was run.
