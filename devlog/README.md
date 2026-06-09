# devlog — development journal

The working memory of this project. **Everything we do gets written here**: what
we worked on each session, the plan for upcoming work, and the reasoning behind
decisions (especially when we change direction). It is committed to the repo so
that future sessions — human or AI — can understand *what* happened and *why*.

If you are an AI agent starting a session: **read this folder first** (latest
session log + any active plan), then `CLAUDE.md` and `docs/`.

## Structure

```
devlog/
  sessions/    one file per work session, dated. What we did, learned, decided.
  plans/       the plan for a specific upcoming task, numbered. Living docs.
  decisions/   ADRs — short records of a decision and WHY (incl. why we changed).
```

## Conventions

- **Sessions:** `sessions/YYYY-MM-DD-short-topic.md`. Append; don't rewrite history.
  End each with "Where we are" and "Next step".
- **Plans:** `plans/NN-short-name.md` (e.g. `01-mic-spike.md`). Update the status
  as work progresses; mark Done when shipped.
- **Decisions (ADR):** `decisions/NNNN-short-title.md`. Each has Status, Context,
  Decision, Consequences. When a decision is reversed, add a new ADR that
  supersedes the old one (and note it) — never delete the old reasoning.

## Index of decisions
- [0001 — Compatibility (OpenGL) renderer](decisions/0001-compatibility-renderer.md)
- [0002 — Single-player first; multiplayer later via the event seam](decisions/0002-single-player-first-multiplayer-via-events.md)
- [0003 — Desktop-only target for v1 (no web)](decisions/0003-desktop-target-no-web.md)
- [0004 — Art pipeline: data-as-code catalog + filename convention](decisions/0004-art-pipeline-catalog.md)
- [0005 — Loudness via peak-dB, not AudioEffectCapture (for v1)](decisions/0005-loudness-via-peak-db.md)

## Active plans
- [01 — Microphone loudness spike](plans/01-mic-spike.md) ← the first thing to build
