@tool
class_name PlaceholderSprite
extends Node2D
## PlaceholderSprite — drop this in any scene and set `art_id`. It draws the
## asset at its exact spec size, anchored at its pivot:
##   * if a real PNG exists for that id, it draws the art;
##   * otherwise it draws a labeled, category-tinted box ("tomato 96x96").
##
## So you build and play the whole game with correctly-sized labeled boxes, and
## the moment real art lands in game/assets/art/{id}.png the same node shows it
## with zero repositioning. Runs in the editor (@tool) so you greybox visually.

@export var art_id: StringName = &"":
	set(value):
		art_id = value
		queue_redraw()

func _draw() -> void:
	var spec := ArtCatalog.get_spec(art_id)
	if spec == null:
		return
	var size := Vector2(spec.size)
	var origin := -size * spec.pivot  # pivot lands on this node's origin (0,0)
	var rect := Rect2(origin, size)

	if ArtCatalog.has_art(art_id):
		draw_texture_rect(ArtCatalog.get_texture(art_id), rect, false)
		return

	# Greybox: filled box + border + label.
	draw_rect(rect, ArtCatalog.category_color(spec.category), true)
	draw_rect(rect, Color.BLACK, false, 2.0)
	var font := ThemeDB.fallback_font
	var label := "%s\n%dx%d" % [String(art_id), spec.size.x, spec.size.y]
	draw_string(font, origin + Vector2(6, 20), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color.WHITE)
