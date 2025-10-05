class_name DevBall
extends RigidBody2D
var original_position: Vector2
signal died(spawn_position:Vector2)

func _ready() -> void:
	lock_rotation = true
	original_position = global_position

func kill()->void:
	call_deferred("respawn")
		
func respawn() -> void:
	died.emit(Vector2(original_position.x, original_position.y))
	queue_free()
	
