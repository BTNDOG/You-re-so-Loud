extends Node

signal wall_destroyed
signal game_over


func _ready() -> void:
	game_over.connect(_player_caught)


func _player_caught():
	get_tree().reload_current_scene.call_deferred()
