extends Node
## GameState — the single source of truth for core game progress.
##
## Holds money, score, and the current stage. It LISTENS to EventBus, mutates
## itself, and emits `*_changed` signals for the UI to render. The UI must never
## write these fields directly.
##
## Registered as an autoload singleton named `GameState`.

signal money_changed(total: float)
signal score_changed(total: int)
signal stage_changed(stage_id: StringName)

var _money: float = 0.0
var _score: int = 0
var _stage: StringName = &""

func _ready() -> void:
	EventBus.sale_completed.connect(_on_sale_completed)
	EventBus.client_attracted.connect(_on_client_attracted)
	EventBus.stage_requested.connect(_on_stage_requested)

# --- Read-only accessors (UI reads through these) --------------------------
func get_money() -> float:
	return _money

func get_score() -> int:
	return _score

func get_stage() -> StringName:
	return _stage

# --- Event handlers (the only place state mutates) -------------------------
func _on_sale_completed(amount: float, _fair: bool) -> void:
	_money += amount
	money_changed.emit(_money)

func _on_client_attracted(_client_id: int) -> void:
	_score += 1
	score_changed.emit(_score)

func _on_stage_requested(stage_id: StringName) -> void:
	_stage = stage_id
	stage_changed.emit(_stage)
