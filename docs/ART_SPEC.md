# Mercado Cardonal — Art Spec

> **This is the initial hand-written version, matching `game/assets/art_catalog.gd`.**
> Once Godot is installed, regenerate it from the game itself by running
> `tools/export_art_spec.gd` (File > Run in the editor). After that, never edit
> this file by hand — change the catalog and re-run the exporter so it stays true.

## For the artist — how to deliver
- **Virtual resolution:** 1920×1080. Everything below is sized for that canvas.
- **Format:** PNG with transparency (alpha), exact pixel dimensions listed.
- **Naming:** name each file exactly `{id}.png` (e.g. `tomato.png`).
- **Delivery:** drop the files into `game/assets/art/`. That's it — the game
  picks them up automatically and the placeholder boxes become your art, in the
  same position and size.
- **Pivot** is the anchor point (normalized): `(0.5, 1.0)` = bottom-center (the
  object "stands" there), `(0, 0)` = top-left, `(0.5, 0.5)` = center. Draw so the
  art's natural anchor matches the pivot.
- **frames > 1** means an animated sprite sheet: that many frames laid out left
  to right in one PNG of `size.x × frames` wide.

## scene
| id | size (px) | pivot | note |
|----|-----------|-------|------|
| `bg_street` | 1920×1080 | (0.00, 0.00) | Full street/market background behind everything |
| `stall_counter` | 1100×420 | (0.50, 1.00) | The feriante's stall / counter the player works at |

## props
| id | size (px) | pivot | note |
|----|-----------|-------|------|
| `scale` | 200×140 | (0.50, 1.00) | Weighing scale — the first cheat surface |
| `bag` | 90×110 | (0.50, 1.00) | Bag goods are placed into |
| `money_bill` | 90×45 | (0.50, 0.50) | Cash / payment |
| `price_sign` | 220×140 | (0.50, 1.00) | Hand-written price sign |

## product
| id | size (px) | pivot | note |
|----|-----------|-------|------|
| `tomato` | 96×96 | (0.50, 0.50) | Tomatoes |
| `cheese` | 130×100 | (0.50, 0.50) | Cheese wheel/wedge |
| `honey_jar` | 80×140 | (0.50, 1.00) | Jar of honey |
| `seeds_sack` | 120×140 | (0.50, 1.00) | Sack of dried seeds |
| `fish` | 180×80 | (0.50, 0.50) | Fish (questionable refrigeration) |

## character
| id | size (px) | pivot | note |
|----|-----------|-------|------|
| `feriante` | 200×360 | (0.50, 1.00) | The player vendor |
| `client_a` | 160×340 | (0.50, 1.00) | A market client |
| `client_b` | 160×340 | (0.50, 1.00) | Another market client |

## ui
| id | size (px) | pivot | note |
|----|-----------|-------|------|
| `shout_meter` | 360×48 | (0.00, 0.00) | Mic loudness / shout meter |
| `reputation_meter` | 360×48 | (0.00, 0.00) | Reputation meter |
| `hud_money_icon` | 48×48 | (0.00, 0.00) | Money HUD icon |
| `hud_score_icon` | 48×48 | (0.00, 0.00) | Score HUD icon |
