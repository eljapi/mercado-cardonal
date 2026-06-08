@abstract
class_name Stage
extends Node
## Stage — abstract base class for every game stage (Attract, Serve, Weigh, ...).
##
## A stage is a self-contained module. It reads input/state, emits events on
## EventBus, and NEVER touches another stage's internals. The stage system calls
## `enter()` once when the stage starts, `_tick(delta)` each frame while active,
## and `exit()` once when it ends.
##
## Requires Godot 4.4+ for `@abstract`. Subclasses MUST implement the abstract
## methods below.

## Stable identifier for this stage (e.g. &"attract"). Used for transitions.
@abstract func get_id() -> StringName

## Called once when this stage becomes active. Set up here.
@abstract func enter() -> void

## Called once when this stage is leaving. Tear down here.
@abstract func exit() -> void

## Called each frame while active. Put per-frame stage logic here.
@abstract func _tick(delta: float) -> void
