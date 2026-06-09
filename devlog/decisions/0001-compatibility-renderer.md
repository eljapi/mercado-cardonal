# 0001 — Use the Compatibility (OpenGL) renderer

**Status:** Accepted (2026-06-08)

## Context
The project is developed across two machines: a laptop with integrated graphics
(no NVIDIA, no guaranteed Vulkan) and a desktop with an NVIDIA GPU. Godot 4's
default Forward+ renderer needs Vulkan; the Mobile renderer also uses Vulkan.

## Decision
Use the **Compatibility** renderer (OpenGL 3). Set in `project.godot`:
`renderer/rendering_method="gl_compatibility"`.

## Consequences
- Runs on any GPU (integrated + NVIDIA) with no per-machine configuration; the
  setting lives in the committed `project.godot` and syncs via git.
- Lighter — better for the modest laptop, plenty for a simple 2D game.
- Also the right backend if we ever export to web/mobile.
- Trade-off: no access to advanced Vulkan-only rendering features. Acceptable —
  2D lights/shaders still work under Compatibility, and we don't need more.
