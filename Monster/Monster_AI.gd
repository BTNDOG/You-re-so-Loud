extends CharacterBody3D

@export var speed := 6

var player : CharacterBody3D = null

var enemy_dir : Vector2

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player") as CharacterBody3D

func _physics_process(_delta: float) -> void:
	if player == null:
		return
	
	var enemy_dir := global_position.direction_to(player.global_position)
	velocity = enemy_dir * speed
	move_and_slide()
