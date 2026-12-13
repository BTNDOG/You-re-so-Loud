class_name VoiceDetectionArea
extends Area3D

@export var volume_requirement : float
@export var barrier : StaticBody3D
@onready var wall_break: AudioStreamPlayer3D = $"../Wall_Break"


var check_volume_timer : Timer



func _ready() -> void:
	
	check_volume_timer = Timer.new()
	check_volume_timer.wait_time = 0.01
	check_volume_timer.timeout.connect(_volume_check)
	add_child(check_volume_timer)
	
	if volume_requirement != null:
		body_entered.connect(_on_entered)
		body_exited.connect(_on_exit)


func _volume_check():
	if Microphone.record_bus_volume >= volume_requirement:
		SignalBus.wall_destroyed.emit()
		check_volume_timer.stop()
		wall_break.play()
		await wall_break.finished
		get_parent().queue_free()
		
	else:
		print("no")



func _on_entered(body : Node3D):
	if body.is_in_group("Player"):
		_volume_check()
		check_volume_timer.start()


func _on_exit(body : Node3D):
	if body.is_in_group("Player"):
		check_volume_timer.stop()
