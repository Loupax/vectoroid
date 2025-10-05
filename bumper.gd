extends Area2D

@export var bounce_multiplier := 1.5
func _on_body_entered(body):	
	var incoming_velocity = body.linear_velocity
	var outgoing_velocity = -incoming_velocity * bounce_multiplier
	var impulse = (outgoing_velocity - incoming_velocity) * body.mass
	body.apply_central_impulse(impulse)
