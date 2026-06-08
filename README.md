# Mercado Cardonal

A 2D meme game: be a *feriante* in a chaotic Chilean *mercado*. **Shout into your
mic** to attract clients, serve them (pick → weigh → bag → charge), and — if you
dare — cheat for quick profit at the cost of your reputation.

Inspired by Mercado Cardonal, Valparaíso. Built for streamers, on PC.

## Status
v1 in development: **single-player, desktop** (Ubuntu dev → Windows export).
Multiplayer (streamer vs streamer) is a planned later step.

## Tech
- Godot 4 (recommend 4.4+) · GDScript

## Docs
- [`docs/DESIGN.md`](docs/DESIGN.md) — the game vision and stages.
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — how the code is organized.
- [`CLAUDE.md`](CLAUDE.md) — hard rules for contributors and AI agents.

## Layout
```
game/
  autoload/   global singletons: EventBus, GameState, ReputationSystem
  core/       reusable base classes & "interfaces" (abstract classes)
  stages/     each game stage as a self-contained module
  ui/         scenes that read state and render it
  assets/     art, audio, fonts
tests/        GUT unit tests for logic/state (no UI needed)
docs/         design & architecture
```
