extends Camera2D

func _process(delta: float) -> void:
	var players = get_tree().get_nodes_in_group("player")
	for p in players:
		if is_instance_valid(p):
			global_position = p.global_position
			return
