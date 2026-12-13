extends Node3D


@export var player_spawn : Marker3D
@export var player : CharacterBody3D

@export_category("Monster")
@export var monster : PackedScene
@export var monster_spawnpoint : Marker3D
@export var monster_can_spawn : int = 4

@export_category("Sound")
@export var ambience : AudioStreamPlayer


var current_score : int = 0
var walls_broken : int = 0
var monster_spawned := false



func _ready() -> void:
	if ambience != null:
		ambience.play()
	
	
	SignalBus.wall_destroyed.connect(_add_to_score)
	
	if player != null:
		player.position = player_spawn.position



func _add_to_score():
	current_score += 1
	walls_broken += 1
	_spawn_monster()



func _spawn_monster():
	if monster_spawned:
		return
	
	
	if walls_broken == monster_can_spawn  and monster != null:
		monster_spawned = true
		var monster_instance := monster.instantiate()
		monster_instance.position = monster_spawnpoint.position
		add_child(monster_instance)
		print("monster_spawn")
