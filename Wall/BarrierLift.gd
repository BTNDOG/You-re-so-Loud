extends Node3D



@export var wall_collison: CSGBox3D



func _ready() -> void:
	pass


func _opened():
	wall_collison.use_collision = false
	print("opened")
