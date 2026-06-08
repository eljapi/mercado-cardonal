@tool
extends EditorScript
## Auto-exports the artist spec sheet FROM the catalog, so it can never go stale.
##
## Run it from the Godot editor: open this file, then File > Run (Ctrl+Shift+X).
## It regenerates docs/ART_SPEC.md from ArtCatalog — listing every asset's id,
## category, pixel size, pivot, animation frames, and whether real art exists.
##
## Future: this can also render a contact-sheet PNG of the labeled boxes.

const OUT_PATH := "res://docs/ART_SPEC.md"
const CATEGORY_ORDER := [&"scene", &"props", &"product", &"character", &"ui"]

func _run() -> void:
	var specs := ArtCatalog.all()
	var by_cat := {}
	for s in specs:
		by_cat.get_or_add(s.category, []).append(s)

	var lines: Array[String] = []
	lines.append("# Mercado Cardonal — Art Spec (auto-generated)")
	lines.append("")
	lines.append("Generated from `game/assets/art_catalog.gd` by `tools/export_art_spec.gd`.")
	lines.append("Do not edit by hand — change the catalog and re-run the exporter.")
	lines.append("")
	lines.append("Virtual resolution: **1920x1080**. Deliver each asset as a PNG with")
	lines.append("transparency, at the exact pixel size, named `{id}.png`, dropped into")
	lines.append("`game/assets/art/`. Pivot is normalized: (0.5,1.0)=bottom-center,")
	lines.append("(0,0)=top-left — it's the point that anchors to the placeholder's spot.")
	lines.append("")

	for cat in CATEGORY_ORDER:
		if not by_cat.has(cat):
			continue
		lines.append("## %s" % String(cat))
		lines.append("")
		lines.append("| id | size (px) | pivot | frames | art? | note |")
		lines.append("|----|-----------|-------|--------|------|------|")
		for s in by_cat[cat]:
			var anim := "%d @ %dfps" % [s.frames, s.fps] if s.frames > 1 else "1"
			var has := "✅" if ArtCatalog.has_art(s.id) else "—"
			lines.append("| `%s` | %dx%d | (%.2f, %.2f) | %s | %s | %s |" % [
				String(s.id), s.size.x, s.size.y, s.pivot.x, s.pivot.y, anim, has, s.note])
		lines.append("")

	var f := FileAccess.open(OUT_PATH, FileAccess.WRITE)
	if f == null:
		push_error("Could not open %s for writing" % OUT_PATH)
		return
	f.store_string("\n".join(lines))
	f.close()
	print("Art spec written to %s (%d assets)" % [OUT_PATH, specs.size()])
