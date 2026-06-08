# Mercado Cardonal — Design

## Vision
A simple, loud, funny game that captures the chaotic soul of a Latin American
*mercado* — specifically Mercado Cardonal in Valparaíso, Chile: filthy, noisy,
alive, with the best fruit, vegetables, cheese, honey, dried seeds, and
(questionably refrigerated) fish. You are a **feriante**, and to survive you must
**raise your voice and call out to your clients**, like a real feriante does.

Goal: a meme game that goes viral. Built for **streamers on PC** (so a real
microphone is always available — this is why we target desktop, not web).

## Core mechanic
**Use your real microphone.** v1 measures raw mic loudness — the louder and more
persistent your shouting, the more you attract clients. A future iteration may
add voice recognition (e.g. actually shouting "¡tomate, casera, tomate!").

## The cheating theme
A true mercado is a little crooked. The player can **cheat** in various ways —
the first being **tampering with the scale** so the client pays for more weight
than they get. Cheating boosts immediate profit but damages **reputation**, which
in turn reduces how many clients you can attract. This honest-vs-greedy tension
is a core part of the identity.

## Stages (the loop)
The game is built as a small sequence of stages. Exact tuning TBD; the shape:

1. **Attract** — shout into the mic to pull clients toward your stall.
2. **Serve / take the order** — the client tells you what they want; you pick it.
3. **Weigh & bag** — weigh the requested goods (the cheat surface lives here:
   the scale) and bag them.
4. **Charge / settle** — collect money; reputation adjusts based on fairness.

(3 or 4 stages total. Each stage is a self-contained module — see ARCHITECTURE.)

## Roadmap
1. **Spike:** confirm desktop mic → loudness on Ubuntu (and verify Windows
   export path).
2. **Slice 1:** Attract stage — shout, meter fills, clients arrive, score.
3. **Slice 2:** Serve + Weigh & Bag — pick item, weigh, bag, charge.
4. **Slice 3:** Cheating + reputation system (scale tampering first).
5. **Polish & feel:** the "viral" layer — chaos, sound, shareable moments.
6. **Multiplayer (later):** streamer vs streamer, real-time. Reasonable because
   both players are on PC. Built on top of the existing event seam, additively.

## Non-goals (for v1)
- No web build (mic on web is unreliable; our audience is on PC anyway).
- No multiplayer yet (but the architecture is built so it's additive later).
- No voice recognition yet (loudness only).
