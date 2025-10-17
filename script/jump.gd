## Node2D that jumps on demand.
class_name Jump extends CharacterBody2D


@export var jump_height := 16.0
@export var time_to_peak := 1.0
@export var time_to_fall := 1.0

@onready var jump_velocity := ((2.0 * jump_height) / time_to_peak) * -1
@onready var jump_gravity := 	((-2.0 * jump_height) / pow(time_to_peak, 2)) * -1
@onready var fall_gravity := 	((-2.0 * jump_height) / (time_to_fall * time_to_peak)) * -1

var grounded := false


func get_current_gravity() -> float:
	return jump_gravity if velocity.y < 0 else fall_gravity


func _physics_process(delta):
	velocity.y += get_current_gravity() * delta
	move_and_slide()
	if position.y >= 0 and not grounded: grounded = true
	position.y = clampf(position.y, -9999, 0)

func jump():
	if not grounded: return
	velocity.y = jump_velocity
	grounded = false
	printt("jumped: ", velocity)
