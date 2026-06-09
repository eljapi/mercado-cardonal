# CLAUDE.md — Mercado Cardonal

Guidance for any AI agent (and human) working in this repository. Read this
fully before writing code. These are **hard rules**, not suggestions.

## What this project is

A 2D meme game where the player is a *feriante* (market vendor) in a chaotic
Chilean *mercado* (inspired by Mercado Cardonal, Valparaíso). The core mechanic
is **shouting into the microphone** to attract clients, then serving them
(pick → weigh → bag → charge). The player can also **cheat** (e.g. tampering
with the scale), which raises short-term profit but damages **reputation**.

See `docs/DESIGN.md` for the full vision and `docs/ARCHITECTURE.md` for how the
code is organized.

- **Engine:** Godot 4 (recommend 4.4+ — see ARCHITECTURE for why).
- **Language:** GDScript.
- **v1 target:** Single-player, desktop. Develop on Ubuntu, export to Windows.
- **Later:** Multiplayer (streamer vs streamer). We do NOT build it now, but we
  build the *seam* it plugs into now (see Hard Rule 1).

## Start here every session
Read **`devlog/`** first — the latest file in `devlog/sessions/`, any active
`devlog/plans/`, and skim `devlog/decisions/`. It is the project's working memory:
what we did, what's planned, and why we made (or changed) decisions. Then read the
rest of this file and `docs/`. **Log your work back into `devlog/`** — update the
session log, advance the active plan, and add an ADR in `devlog/decisions/` when a
real decision is made or reversed.

## Hard Rules

### 1. State is separate from rendering. State changes ONLY through events.
- Game truth lives in the autoload state singletons (`GameState`,
  `ReputationSystem`, …). It never lives inside visual nodes.
- The UI / scenes only **read** state and **display** it. They must not own it.
- Player actions and game occurrences become **events** emitted on `EventBus`.
- State singletons **listen** to events and mutate themselves, then emit
  "changed" signals that the UI reacts to.
- Why: in multiplayer, the *same events* get sent over the network and replayed
  against a copy of the state. If you mutate state directly from UI code, you
  break this seam and multiplayer becomes a rewrite. **Never bypass the event
  flow as a shortcut.**

### 2. Prefer modularity and code reuse — always.
- No copy-paste. If you write something twice, extract it.
- Each system does one job and exposes a small, documented public API.
- New behavior should compose existing pieces, not duplicate them.
- A "stage" must be a self-contained module that plugs into the stage system
  without other stages needing to know about it.

### 3. Fully use OOP where GDScript allows it.
- Use `class_name`, inheritance (`extends`), and abstract base classes
  (`@abstract`, Godot 4.4+) to model shared behavior.
- Encapsulate: keep fields private (`_underscore` convention) and expose intent
  through methods, not raw field access.
- GDScript has **no real interfaces** — emulate them with abstract base classes
  (see `game/core/`) and document the contract. Honor the contract.
- Use static typing on every declaration (`var x: int`, `func f() -> void`).

### 4. Keep work in thin vertical slices.
- One slice = one small, playable, testable change. Finish and verify it before
  starting the next. Do not build many systems half-way in parallel.

### 5. Tests stay green.
- Tests live in `tests/` (GUT — Godot Unit Test). State/logic singletons must be
  testable without the UI. If you change a system's public API, update its tests
  and `docs/ARCHITECTURE.md` in the same change.

## Before you finish any task
- Did you respect the event → state → render flow (Rule 1)?
- Did you reuse instead of duplicate (Rule 2)?
- Are types annotated and contracts honored (Rule 3)?
- Is it a coherent slice with tests passing (Rules 4, 5)?
