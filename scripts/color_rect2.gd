extends Node

@export var color_rect:ColorRect

const MAX_PORTALS: int = 3

@export var swirl_portals: Array[SwirlPortal]



func _process(_delta: float) -> void:
	var mat := color_rect.material as ShaderMaterial

	if mat == null:
		return

	var viewport_size := color_rect.get_viewport_rect().size
	var canvas_transform := color_rect.get_viewport().get_canvas_transform()

	var centers := PackedVector2Array()
	var amounts := PackedFloat32Array()

	var count: int = 0

	for portal in swirl_portals:
		if count >= MAX_PORTALS:
			break

		if not is_instance_valid(portal):
			continue

		if not portal.is_visible_in_tree():
			continue

		var screen_position: Vector2 = (
			canvas_transform * portal.global_position
		)

		centers.append(screen_position / viewport_size)
		amounts.append(portal.effect_amount)

		count += 1

	mat.set_shader_parameter("swirl_centers", centers)
	mat.set_shader_parameter("swirl_amounts", amounts)
	mat.set_shader_parameter("swirl_count", count)
	mat.set_shader_parameter("viewport_size", viewport_size)
