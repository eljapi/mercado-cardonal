class_name ArtSpec
extends Resource
## ArtSpec — the contract for one visual asset.
##
## This is the single source of truth for an asset's *dimensions and anchoring*,
## independent of whether real art exists yet. Code and scenes lay out against
## these numbers; the artist later draws to them. See docs/ART_SPEC.md.
##
## `pivot` is NORMALIZED (0..1): (0.5, 1.0) = bottom-center, (0, 0) = top-left.
## The pivot is the point that sits at the node's origin, so swapping a
## placeholder for real art of the same size keeps everything in place.

@export var id: StringName = &""
@export var category: StringName = &""   ## one of: scene, props, product, character, ui
@export var size: Vector2i = Vector2i(64, 64)
@export var pivot: Vector2 = Vector2(0.5, 1.0)
@export var frames: int = 1               ## >1 means an animated sprite sheet (frames laid out horizontally)
@export var fps: int = 0
@export var note: String = ""

static func make(
		p_id: StringName,
		p_category: StringName,
		p_size: Vector2i,
		p_pivot: Vector2,
		p_note: String = "",
		p_frames: int = 1,
		p_fps: int = 0) -> ArtSpec:
	var s := ArtSpec.new()
	s.id = p_id
	s.category = p_category
	s.size = p_size
	s.pivot = p_pivot
	s.note = p_note
	s.frames = p_frames
	s.fps = p_fps
	return s
