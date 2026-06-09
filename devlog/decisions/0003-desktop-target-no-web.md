# 0003 — Desktop-only target for v1 (no web build)

**Status:** Accepted (2026-06-08)

## Context
The game's core mechanic is the microphone. Web was attractive for viral reach,
but Godot's HTML5 microphone support is historically unreliable (browser
getUserMedia quirks, autoplay/gesture gating, threading). The audience is
streamers, who are on PC with real microphones.

## Decision
Target **desktop only** for v1 (develop on Ubuntu, export to Windows). No web
build. Mic capture is rock-solid on desktop.

## Consequences
- The riskiest part of the mechanic (mic) runs on the platform where it's most
  reliable.
- We lose instant browser-link virality, but gain a working core. Streamers share
  via their streams/clips anyway.
- Revisit web only if there's a strong reason and after the desktop game works.
