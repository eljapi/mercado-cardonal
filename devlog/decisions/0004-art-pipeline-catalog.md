# 0004 — Art pipeline: data-as-code catalog + filename convention

**Status:** Accepted (2026-06-08)

## Context
Real sprites will be hard to get and come late (external artist). We must build
and play the entire game before any art exists, then drop art in with minimal
work. We also delegate most coding to AI, so the system must be hard to corrupt.

## Decision
Decouple art from code: **reference assets by id, never by image path.**
- `ArtSpec` (Resource) = the contract for one asset (id, size, pivot, frames).
- `ArtCatalog` (static, data-as-code) = registry of all assets + dimensions, and
  texture resolution: real PNG at `game/assets/art/{id}.png` if present, else a
  `PlaceholderTexture2D` at the spec size.
- `PlaceholderSprite` (@tool) draws labeled boxes in-editor until art lands.
- `tools/export_art_spec.gd` auto-generates `docs/ART_SPEC.md` FROM the catalog,
  so the artist brief can't drift.

Chose data-as-code over a hand-edited `.tres` manifest because it's typed,
validated on load, diff-friendly, AI-safe, and "drop a correctly-named PNG in a
folder" is the simplest possible delivery.

## Consequences
- Game is fully playable with boxes; delivering art = drop a PNG, no code changes.
- The artist brief is generated from the actual game (always accurate).
- If we later want visual asset editing in Godot's inspector, we can convert the
  catalog to a `.tres` — the `ArtSpec` contract stays identical.
