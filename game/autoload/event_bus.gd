extends Node
## EventBus — the central nervous system of the game.
##
## This is the ONLY channel through which things-that-happen are announced.
## It holds NO state and NO logic: it only declares signals. Producers emit;
## State singletons and UI listen.
##
## Why this matters: in multiplayer these same events get serialized and sent
## over the network, then replayed against a remote copy of the state. Never
## mutate state directly as a shortcut — always go through an event here.
##
## Registered as an autoload singleton named `EventBus`.

# --- Attract stage ---------------------------------------------------------
## Emitted continuously while the player shouts. `volume` is normalized 0.0..1.0.
signal player_shouted(volume: float)
## Emitted when a client is drawn to the stall.
signal client_attracted(client_id: int)

# --- Serve / weigh / bag stage --------------------------------------------
## The client asked for a product.
signal item_requested(item_id: StringName)
## The player placed/selected a product to serve.
signal item_selected(item_id: StringName)
## A weight reading was produced. `grams` is the value SHOWN to the client
## (which may differ from real weight if the scale is tampered — see Cheatable).
signal item_weighed(item_id: StringName, grams: float)

# --- Cheating --------------------------------------------------------------
## The player tampered with a cheatable device (e.g. the scale).
signal cheat_applied(kind: StringName)

# --- Settlement ------------------------------------------------------------
## A sale was completed. `amount` is money collected; `fair` is whether the
## client got an honest deal.
signal sale_completed(amount: float, fair: bool)

# --- Flow ------------------------------------------------------------------
## Request a transition to another stage.
signal stage_requested(stage_id: StringName)
