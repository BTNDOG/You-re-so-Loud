extends Node3D


@export var player_spawn : Marker3D

@export var player : CharacterBody3D


func _ready() -> void:
	if player != null:
		player.position = player_spawn.position
