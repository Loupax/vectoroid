extends Control

@export var grid_size: int = 64
func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if data is Dictionary and data.has("scene") and data.scene is PackedScene:
		return true
	return false

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var instance = data.scene.instantiate()
	%Level.add_child(instance)
	instance.global_position = get_global_mouse_position()
