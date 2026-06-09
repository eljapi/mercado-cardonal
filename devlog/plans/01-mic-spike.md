# Plan 01 — Microphone loudness spike

**Status:** Planned (blocked on Godot install)
**Why first:** The mic is both the core mechanic AND the biggest unknown. Prove
it works cleanly before building anything on top of it. Everything else (stages,
weighing, art) is conventional and low-risk.

## Goal / definition of done
You shout → an on-screen bar fills smoothly and responsively. You go quiet → it
drops. The value is emitted as `EventBus.player_shouted(volume)` so the spike is
the real foundation, not a throwaway.

## Approach (from research — see ADR 0005)
For loudness we do NOT need to read audio buffers. We route the mic to a muted
bus and read its **peak volume in dB** each frame, convert to linear, smooth,
and normalize to 0..1. `AudioEffectCapture` (raw samples / RMS) is deferred to the
future voice-recognition phase.

## Setup steps (in the Godot editor)
1. Project Settings → Audio → **Enable audio input**. *(Already set in
   `project.godot`: `audio/driver/enable_input=true`.)*
2. Add an audio bus named `Record`, **mute it** (prevents speaker feedback).
3. Add an `AudioStreamPlayer`: stream = `AudioStreamMicrophone`, output bus =
   `Record`, **Autoplay on**.
4. Attach the loudness script (below) and a simple bar UI that listens to
   `EventBus.player_shouted`.

## Core script (Godot 4 API — mind the renamed functions)
> ⚠️ Godot 4 renamed `db2linear`/`linear2db` → `db_to_linear`/`linear_to_db`.
> Many online tutorials use the old Godot 3 names. Do not copy those.

```gdscript
extends Node

const AMPLIFY := 4.0        # tune per mic so a normal shout reaches ~1.0
const SMOOTHING := 10       # frames to average; higher = smoother, laggier

var _samples: Array[float] = []
@onready var _bus := AudioServer.get_bus_index("Record")

func _process(_delta: float) -> void:
    var linear := db_to_linear(AudioServer.get_bus_peak_volume_left_db(_bus, 0))
    _samples.push_front(linear)
    if _samples.size() > SMOOTHING:
        _samples.pop_back()
    var avg := _samples.reduce(func(a, b): return a + b, 0.0) / _samples.size()
    var volume := clampf(avg * AMPLIFY, 0.0, 1.0)
    EventBus.player_shouted.emit(volume)
```

## Things to verify / tune during the spike
- `AMPLIFY` so a normal shout reaches ~1.0 without clipping at idle.
- `SMOOTHING` — responsive vs jittery trade-off.
- Background noise floor: does an empty room idle near 0? May need a noise gate.
- Does it pick the right input device? Behaviour with no mic plugged in.
- Confirm it behaves the same on the integrated-GPU laptop and NVIDIA desktop.

## Out of scope (deliberately)
- Attracting clients, scoring, any other stage — that's the NEXT slice, which
  just subscribes to the same `player_shouted` event.
- Voice recognition / shouting specific words — far-future, needs
  `AudioEffectCapture`.

## References
- Godot docs — Recording with microphone:
  https://docs.godotengine.org/en/stable/tutorials/audio/recording_with_microphone.html
- AudioStreamMicrophone:
  https://docs.godotengine.org/en/stable/classes/class_audiostreammicrophone.html
- The Shaggy Dev (good walkthrough; uses old Godot 3 fn names):
  https://shaggydev.com/2022/07/14/godot-microphone/
