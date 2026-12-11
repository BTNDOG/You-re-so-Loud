extends Node3D


@export var player_spawn : Marker3D
@export var player : CharacterBody3D

var current_score : int = 0

var monster_can_spawn : int = randi_range(4,7)

var monster_spawned := false

func _ready() -> void:
	print(monster_can_spawn)
	SignalBus.wall_destroyed.connect(_add_to_score)
	
	if player != null:
		player.position = player_spawn.position



func _add_to_score():
	current_score += 1
	_spawn_monster()



func _spawn_monster():
	if monster_spawned:
		return
	
	
	if current_score >= monster_can_spawn:
		monster_spawned = true
		print("monster_spawn")
