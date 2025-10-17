## Node that makes the window invisible.
class_name TransparentWindow extends Node


func _ready():
	get_viewport().transparent_bg = true
