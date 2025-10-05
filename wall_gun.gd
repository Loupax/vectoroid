extends Sprite2D
@export var rate_of_fire: Timer
@export var bullet_mass: float = 1.0
var bullet_scene: PackedScene = preload("res://Bombs/TimeBomb.tscn")
const BULLET_SPEED:float = 800.0

func _ready() -> void:
	rate_of_fire.timeout.connect(shoot)
	rate_of_fire.start(-1)
	
func shoot() -> void:
	var bullet:RigidBody2D = bullet_scene.instantiate()
	bullet.mass = bullet_mass
	bullet.global_position = global_position
	get_tree().current_scene.add_child(bullet)
	var direction = Vector2.RIGHT.rotated(global_rotation)
	bullet.apply_impulse(direction * BULLET_SPEED)
	#bullet.velocity = direction * BULLET_SPEED
