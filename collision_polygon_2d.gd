@tool
extends CollisionPolygon2D

@export var LevelPolygon: Polygon2D

func _ready() -> void:
	polygon = LevelPolygon.polygon 
	%Line2D.points = LevelPolygon.polygon
	%Line2D.transform = LevelPolygon.transform
	position = LevelPolygon.position
	pass
