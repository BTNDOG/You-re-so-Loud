extends CharacterBody3D

@export var speed := 5.8
@onready var monster_animations: AnimatedSprite3D = $MonsterAnimations

var player : CharacterBody3D = null

var enemy_dir

func _ready() -> void:
	player = get_tree().get_first_node_in_group("Player") as CharacterBody3D

func _physics_process(_delta: float) -> void:
	if player == null:
		return
	
	enemy_dir = global_position.direction_to(player.global_position)
	velocity = enemy_dir * speed
	move_and_slide()


func _on_kill_zone_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		SignalBus.game_over.emit()
		print("GOT PLAYER")


func _on_close_zone_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		monster_animations.play("Close")



func _on_close_zone_body_exited(body: Node3D) -> void:
	if body.is_in_group("Player"):
		monster_animations.play("Normal")
