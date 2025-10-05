extends Node2D

@onready var ball_scene: PackedScene = preload("res://dev_ball.tscn") 
func _ready() -> void:
	$DevBall.died.connect(_on_ball_died)

func _on_ball_died(spawn_position: Vector2) -> void:
	await get_tree().create_timer(1.0).timeout
	var new_ball = ball_scene.instantiate() as DevBall
	new_ball.global_position = spawn_position
	add_child(new_ball)
	
	new_ball.died.connect(_on_ball_died)


func _on_deathzone_body_entered(body: Node2D) -> void:
	if body is DevBall:
		body.kill()


func _on_goal_body_entered(body: Node2D) -> void:
	if body is DevBall:
		print("You won!")
