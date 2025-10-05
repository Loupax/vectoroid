extends StaticBody2D
@export var mouse_joint: Joint2D
@onready var collider: Area2D = $Area2D
func _ready() -> void:
	# This shouldn't collide, it only exists for the joint to connect to
	collision_layer = 0
	collision_mask = 0
	
func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			var bds = collider.get_overlapping_bodies()
			if bds:
				mouse_joint.node_b = bds[0].get_path()
		else:
			mouse_joint.node_b = NodePath("")

func _physics_process(_delta):
	global_position = get_global_mouse_position()
