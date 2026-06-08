# Mercado Cardonal — Architecture

This document defines the module boundaries and the contracts between them.
If you change a public API, update this file in the same change.

## The golden seam: Event → State → Render

```
  Player / game        EventBus            State singletons        UI / Scenes
  ------------         ---------           ----------------        -----------
  shout, pick,   --->  emits      ---->    GameState,        --->  read state,
  weigh, cheat         signals             ReputationSystem        display only
                                           (the truth)
                                              |
                                              '--> emit "changed" signals -->
```

1. Something happens (player shouts, tampers the scale, completes a sale).
2. It is published as an **event** on `EventBus` (a global signal hub).
3. **State singletons** listen, mutate their own state, and emit `*_changed`
   signals.
4. **UI** listens to those `*_changed` signals (or reads state) and renders.

UI never mutates state. State never reaches into UI. This is what makes
multiplayer additive: the same `EventBus` events can be serialized and sent over
the network, then replayed against a remote copy of the state. **Do not bypass
this flow.**

## Autoloads (global singletons) — `game/autoload/`

| Singleton          | Responsibility                                              |
|--------------------|------------------------------------------------------------|
| `EventBus`         | Central signal hub. Declares all game events. Holds NO state and NO logic — just signals. |
| `GameState`        | The truth: money, score, current stage, current client. Listens to `EventBus`, mutates, emits `*_changed`. |
| `ReputationSystem` | The truth for reputation. Listens to cheat/sale events, adjusts reputation, emits `reputation_changed`. |

Add new global state as a new focused singleton rather than overloading these.

## Reusable base classes & "interfaces" — `game/core/`

GDScript has classes, inheritance, and abstract classes (`@abstract`, Godot
4.4+) but **no formal interfaces**. We emulate interfaces with abstract base
classes and document the contract.

| File              | Kind            | Contract                                       |
|-------------------|-----------------|------------------------------------------------|
| `stage.gd`        | abstract class  | Base for every stage. Subclasses implement `enter()`, `exit()`, and `_tick(delta)`. The stage system drives these. |
| `cheatable.gd`    | abstract class  | "Interface" for anything the player can cheat with (e.g. the scale). Subclasses implement `apply_cheat()` / `is_tampered()` and must emit the corresponding `EventBus` event. |

## Stages — `game/stages/`
Each stage is a self-contained module extending `Stage`. A stage:
- reads input/state, emits events on `EventBus`,
- never reads or writes another stage's internals,
- can be developed and tested in isolation.

## UI — `game/ui/`
Scenes and HUD. Read-only with respect to game state. Connect to `*_changed`
signals to update visuals.

## Tests — `tests/`
GUT (Godot Unit Test). Because state/logic lives in singletons independent of the
UI, it is unit-testable: emit an event on `EventBus`, assert the resulting state.
Every logic change ships with a test.

## Why Godot 4.4+
Godot 4.4 added first-class `@abstract` classes and methods, which we rely on for
the OOP contracts above (`Stage`, `Cheatable`). On older 4.x you would have to
emulate abstractness with runtime errors. Pin the version once Godot is installed.

## Multiplayer (future, not built yet)
When we add it: serialize `EventBus` events, send over Godot's high-level
multiplayer (ENet for desktop-to-desktop is fine here since both players are on
PC), and replay them against each peer's state. No gameplay rewrite required —
that is the entire point of the seam above.
