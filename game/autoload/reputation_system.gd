extends Node
## ReputationSystem — the source of truth for the player's reputation.
##
## Cheating earns short-term money but lowers reputation; fair dealing slowly
## restores it. Reputation feeds back into gameplay (e.g. how many clients you
## can attract). Listens to EventBus; never mutated directly by the UI.
##
## Registered as an autoload singleton named `ReputationSystem`.

signal reputation_changed(value: float)

const MAX: float = 1.0
const MIN: float = 0.0
const CHEAT_PENALTY: float = 0.15
const FAIR_REWARD: float = 0.02

var _reputation: float = 1.0

func _ready() -> void:
	EventBus.cheat_applied.connect(_on_cheat_applied)
	EventBus.sale_completed.connect(_on_sale_completed)

func get_reputation() -> float:
	return _reputation

func _set_reputation(value: float) -> void:
	_reputation = clampf(value, MIN, MAX)
	reputation_changed.emit(_reputation)

func _on_cheat_applied(_kind: StringName) -> void:
	_set_reputation(_reputation - CHEAT_PENALTY)

func _on_sale_completed(_amount: float, fair: bool) -> void:
	if fair:
		_set_reputation(_reputation + FAIR_REWARD)
