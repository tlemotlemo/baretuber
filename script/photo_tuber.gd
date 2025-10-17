## Sprite that switches between two images as the [method talk] and [method stop_talking] methods are called.
class_name PhotoTuber extends Sprite2D


@export var idle_image : Texture2D
@export var talking_image : Texture2D


func talk():
	texture = talking_image


func stop_talking():
	texture = idle_image


func _ready():
	stop_talking()
