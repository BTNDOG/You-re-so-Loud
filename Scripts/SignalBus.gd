extends Node

signal wall_destroyed
signal game_over
signal player_escaped


func _ready() -> void:
	game_over.connect(_player_caught)
	player_escaped.connect(_game_win)


func _player_caught():
	get_tree().change_scene_to_file.call_deferred("res://Monster/jumpscare.tscn")


func _game_win():
	print("you win")
	get_tree().change_scene_to_file.call_deferred("uid://r7h8sgiib82r")
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
