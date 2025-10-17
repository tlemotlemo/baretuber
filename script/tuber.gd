## Sends signals for whenever the microphone passes above or below a given threshold. [br]
## This provides the basic functionality required for a stream avatar, such as a PNGTuber.
class_name Tuber extends Node


@export var threshold := 0.5

var past_threshold := false
var mic_channel_index : int

signal passed_threshold
signal returned_below_threshold


func _ready():
	mic_channel_index = AudioServer.get_bus_index("Microphone")


func _process(delta):
	var current_mic_audio := (AudioServer.get_bus_peak_volume_left_db(mic_channel_index,0) + AudioServer.get_bus_peak_volume_right_db(mic_channel_index,0)) / 2
	current_mic_audio = db_to_linear(current_mic_audio)
	current_mic_audio *= 10
	current_mic_audio = clamp(current_mic_audio, 0, 1)
	if current_mic_audio >= threshold and not past_threshold:
		past_threshold = true
		passed_threshold.emit()
	if current_mic_audio <= threshold and past_threshold:
		past_threshold = false
		returned_below_threshold.emit()
