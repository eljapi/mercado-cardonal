# 0002 — Single-player first; multiplayer later via the event seam

**Status:** Accepted (2026-06-08)

## Context
The long-term vision includes two-player competition (streamer vs streamer).
Real-time networked multiplayer is hard (NAT traversal, relay/dedicated servers,
state sync) and would stall the project if tackled first. We need to validate the
core gameplay loop quickly.

## Decision
Build **single-player first**. Do NOT build networking now, but build the *seam*
it will plug into: **state is separate from rendering, and state changes only
through events** (`EventBus` → state singletons → UI). In single-player, events
update local state directly; in multiplayer, the same events are serialized and
replayed against a remote copy of the state.

## Consequences
- Fast validation of the fun core (shout → attract → serve → cheat) without
  network complexity.
- Multiplayer becomes additive, not a rewrite — but ONLY if we never bypass the
  event flow as a shortcut. This is enforced as a hard rule in `CLAUDE.md`.
- Because both players will be on PC, real-time networking is reasonable when we
  get there (desktop-to-desktop ENet is fine).

## Notes
We also considered async/leaderboard competition (easier, very viral-friendly) as
an alternative to real-time. Deferred, not rejected — revisit when multiplayer
work actually starts.
