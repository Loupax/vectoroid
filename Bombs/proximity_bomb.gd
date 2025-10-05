extends RigidBody2D

@onready var deletion_timer: Timer = $ExplosionTimer
@onready var explosion_effect: GPUParticles2D = $Explosion
@onready var explosion_range: Area2D = $ExplosionRange
@export var explosion_force: float = 80000.0


var force_applied: bool
func _ready() -> void:
	var kill = func ():
		apply_explosion_force()
		remove_child(explosion_effect)
		explosion_effect.global_position = global_position
		get_tree().current_scene.add_child(explosion_effect)
		explosion_effect.restart()
		queue_free()
		
	deletion_timer.timeout.connect(kill)

func apply_explosion_force() -> void:
	if force_applied:
		return
	force_applied = true
	var bodies: Array = explosion_range.get_overlapping_bodies()
	
	for body in bodies:
		if body is RigidBody2D:
			var target: RigidBody2D = body as RigidBody2D
			var direction: Vector2 = (target.global_position - global_position).normalized()
			var distance: float = global_position.distance_to(target.global_position)
			var falloff: float = 1.0 / max(1.0, distance / 100.0)
			target.apply_central_impulse(direction * explosion_force * falloff)


func _on_explosion_finished() -> void:
	explosion_effect.queue_free()


func _on_explosion_range_body_entered(body: Node2D) -> void:
	if body is DevBall:
		deletion_timer.start()
