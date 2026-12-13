extends Control


@onready var play: Button = $ColorRect/VBoxContainer/Play
@onready var quit: Button = $ColorRect/VBoxContainer/Quit




func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Gamescenes/gs_1.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
