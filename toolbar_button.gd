extends Button

class_name ToolbarButton

@export var scene:PackedScene

func _get_drag_data(at_position: Vector2) -> Variant:
	var preview = TextureRect.new()
	preview.texture = icon 
	preview.size = Vector2(64, 64)
	preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	preview.pivot_offset = preview.size / 2
	
	set_drag_preview(preview)
	var data_to_send = {
		"source": "ui_button",
		"scene": scene
	}
	return data_to_send
