extends Control


@onready var play: Button = $ColorRect/VBoxContainer/Play
@onready var quit: Button = $ColorRect/VBoxContainer/Quit



func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Gamescenes/Menuscenes/loading_screen.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
