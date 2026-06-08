@abstract
class_name Cheatable
extends Node
## Cheatable — "interface" (abstract base) for anything the player can cheat with,
## e.g. the scale. GDScript has no real interfaces, so we model the contract as
## an abstract class. Implementers MUST emit `EventBus.cheat_applied(...)` when a
## cheat is applied, so ReputationSystem can react. Keeping the emission inside
## the implementer guarantees the event seam is never bypassed.
##
## Requires Godot 4.4+ for `@abstract`.

## A stable name for this cheat surface (e.g. &"scale").
@abstract func get_cheat_kind() -> StringName

## Apply the cheat. Implementers MUST emit
## `EventBus.cheat_applied(get_cheat_kind())` here.
@abstract func apply_cheat() -> void

## Whether this device is currently tampered.
@abstract func is_tampered() -> bool
