extends Node3D


@onready var audio_input: AudioStreamPlayer3D = $AudioInput

var record_bus_indx : int

func _ready() -> void:
	record_bus_indx = AudioServer.get_bus_index("Record")


func _process(_delta: float) -> void:
	var record_bus_volume := AudioServer.get_bus_peak_volume_left_db(record_bus_indx, 0)
	record_bus_volume = db_to_linear(record_bus_volume)
	print(record_bus_volume)
