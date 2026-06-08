class_name ArtCatalog
extends RefCounted
## ArtCatalog — the registry of every visual asset and its dimensions.
##
## Source of truth = the `_build()` list below (data-as-code: typed, validated on
## load, easy to diff and to edit via AI). To resolve a texture, callers ask by
## id: if a real PNG exists at `res://game/assets/art/{id}.png` it is used,
## otherwise a correctly-sized PlaceholderTexture2D is returned. So delivering
## art = dropping a correctly-named PNG into that folder. No code changes.
##
## All access is static so it works in @tool editor scripts without autoloads.

const ART_DIR := "res://game/assets/art/"

static var _specs: Dictionary = {}

# --- Public API ------------------------------------------------------------
static func all() -> Array[ArtSpec]:
	_ensure()
	var out: Array[ArtSpec] = []
	for s in _specs.values():
		out.append(s)
	return out

static func get_spec(id: StringName) -> ArtSpec:
	_ensure()
	return _specs.get(id, null)

static func has_art(id: StringName) -> bool:
	return ResourceLoader.exists(_path(id))

## Returns the real texture if present, else a placeholder at the spec's size.
static func get_texture(id: StringName) -> Texture2D:
	if has_art(id):
		return load(_path(id)) as Texture2D
	var ph := PlaceholderTexture2D.new()
	var spec := get_spec(id)
	if spec != null:
		ph.size = Vector2(spec.size)
	return ph

## A category tint for greybox boxes, so asset types are visually distinct.
static func category_color(category: StringName) -> Color:
	match category:
		&"scene": return Color(0.20, 0.25, 0.35, 0.60)
		&"props": return Color(0.45, 0.30, 0.20, 0.70)
		&"product": return Color(0.20, 0.45, 0.25, 0.70)
		&"character": return Color(0.45, 0.20, 0.40, 0.70)
		&"ui": return Color(0.15, 0.35, 0.45, 0.70)
		_: return Color(0.50, 0.50, 0.50, 0.70)

# --- Internals -------------------------------------------------------------
static func _path(id: StringName) -> String:
	return ART_DIR + String(id) + ".png"

static func _ensure() -> void:
	if not _specs.is_empty():
		return
	for s in _build():
		_specs[s.id] = s

## The seed catalog. Dimensions assume a 1920x1080 virtual resolution.
## Pivots are normalized; bottom-center for things standing on the ground,
## top-left for full-frame backgrounds and HUD elements. Tune freely — the
## artist spec is generated FROM this list (tools/export_art_spec.gd).
static func _build() -> Array[ArtSpec]:
	var list: Array[ArtSpec] = [
		# --- scene (backgrounds / large static environment) ---
		ArtSpec.make(&"bg_street", &"scene", Vector2i(1920, 1080), Vector2(0, 0), "Full street/market background behind everything"),
		ArtSpec.make(&"stall_counter", &"scene", Vector2i(1100, 420), Vector2(0.5, 1.0), "The feriante's stall / counter the player works at"),

		# --- props (booth furniture & objects) ---
		ArtSpec.make(&"scale", &"props", Vector2i(200, 140), Vector2(0.5, 1.0), "Weighing scale — the first cheat surface"),
		ArtSpec.make(&"bag", &"props", Vector2i(90, 110), Vector2(0.5, 1.0), "Bag goods are placed into"),
		ArtSpec.make(&"money_bill", &"props", Vector2i(90, 45), Vector2(0.5, 0.5), "Cash / payment"),
		ArtSpec.make(&"price_sign", &"props", Vector2i(220, 140), Vector2(0.5, 1.0), "Hand-written price sign"),

		# --- product (the goods you sell) ---
		ArtSpec.make(&"tomato", &"product", Vector2i(96, 96), Vector2(0.5, 0.5), "Tomatoes"),
		ArtSpec.make(&"cheese", &"product", Vector2i(130, 100), Vector2(0.5, 0.5), "Cheese wheel/wedge"),
		ArtSpec.make(&"honey_jar", &"product", Vector2i(80, 140), Vector2(0.5, 1.0), "Jar of honey"),
		ArtSpec.make(&"seeds_sack", &"product", Vector2i(120, 140), Vector2(0.5, 1.0), "Sack of dried seeds"),
		ArtSpec.make(&"fish", &"product", Vector2i(180, 80), Vector2(0.5, 0.5), "Fish (questionable refrigeration)"),

		# --- character (player + clients; bump frames>1 when animated) ---
		ArtSpec.make(&"feriante", &"character", Vector2i(200, 360), Vector2(0.5, 1.0), "The player vendor"),
		ArtSpec.make(&"client_a", &"character", Vector2i(160, 340), Vector2(0.5, 1.0), "A market client"),
		ArtSpec.make(&"client_b", &"character", Vector2i(160, 340), Vector2(0.5, 1.0), "Another market client"),

		# --- ui (HUD / meters) ---
		ArtSpec.make(&"shout_meter", &"ui", Vector2i(360, 48), Vector2(0, 0), "Mic loudness / shout meter"),
		ArtSpec.make(&"reputation_meter", &"ui", Vector2i(360, 48), Vector2(0, 0), "Reputation meter"),
		ArtSpec.make(&"hud_money_icon", &"ui", Vector2i(48, 48), Vector2(0, 0), "Money HUD icon"),
		ArtSpec.make(&"hud_score_icon", &"ui", Vector2i(48, 48), Vector2(0, 0), "Score HUD icon"),
	]
	return list
