# 0005 — Measure loudness via peak-dB, not AudioEffectCapture (for v1)

**Status:** Accepted (2026-06-08)

## Context
The core mechanic needs "how loud is the player shouting" as a 0..1 value. Godot
4 offers two paths:
1. `AudioServer.get_bus_peak_volume_left_db()` — instantaneous loudness in dB.
2. `AudioEffectCapture` — read the raw sample ring buffer (RMS, frequency, etc.).

## Decision
Use **peak-dB** (option 1) for v1: route mic → muted `Record` bus, read peak
volume per frame, `db_to_linear()`, average over ~10 frames to de-jitter, clamp
to 0..1. Defer `AudioEffectCapture` to the future voice-recognition phase, where
we actually need the raw samples.

## Consequences
- Far simpler: no buffer management; ~15 lines of code.
- Enough for the entire "shout to attract" mechanic.
- ⚠️ Godot 4 renamed `db2linear`/`linear2db` → `db_to_linear`/`linear_to_db`.
  Most online tutorials use the old Godot 3 names — do not copy them verbatim.

## References
See `plans/01-mic-spike.md` for the full plan and code, and its linked Godot docs.
