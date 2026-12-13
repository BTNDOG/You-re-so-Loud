extends CanvasLayer

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var jumpscare__time: Timer = $"Jumpscare _time"


func _ready() -> void:
	jumpscare__time.start()
	jumpscare__time.timeout.connect(func() -> void:
		get_tree().change_scene_to_file("res://Gamescenes/Menuscenes/menu.tscn"))
