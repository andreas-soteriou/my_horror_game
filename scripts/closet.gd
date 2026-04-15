class_name Closet extends Node3D

@onready var left_door_animation: AnimationPlayer = $left_door_interaction
@onready var right_door_animation: AnimationPlayer = $right_door_interaction

var is_left_door_open: bool = false
var is_right_door_open: bool = false

func can_interact_with_left_door() -> bool:
	return not left_door_animation.current_animation in ["open", "close"] 

func can_interact_with_right_door() -> bool:
	return not right_door_animation.current_animation in ["open", "close"]

func toggle_left_door() -> void:
	is_left_door_open = not is_left_door_open

	# Play open animation for the left door
	if is_left_door_open:
		left_door_animation.play("open")
	else:
		left_door_animation.play("close")

func toggle_right_door() -> void:
	is_right_door_open = not is_right_door_open

	# Play open animation for the right door
	if is_right_door_open:
		right_door_animation.play("open")
	else:
		right_door_animation.play("close")
