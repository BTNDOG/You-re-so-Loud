extends Node3D

@export var camera_sens := 0.002


@export var Camera : Camera3D
@onready var player_character : CharacterBody3D = get_parent()



func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED



func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		
		if player_character:
			player_character.rotate_y(-event.relative.x * camera_sens)
			
			rotate_x(-event.relative.y * camera_sens)
			rotation.x = clamp(rotation.x, deg_to_rad(-85), deg_to_rad(85))
	
	if event.is_action_pressed("mouse_release"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
