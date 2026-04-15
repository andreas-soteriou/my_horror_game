class_name Drawer extends Node3D

var is_left_drawer_open: bool = false
var is_right_drawer_open: bool = false

func toggle_left_drawer() -> void:
	is_left_drawer_open = not is_left_drawer_open

	#left drawer opens
	if is_left_drawer_open:
		$left_animation.play("left_open")
	else:
		$left_animation.play("left_close")

func toggle_right_drawer() -> void:
	is_right_drawer_open = not is_right_drawer_open

	if is_right_drawer_open:
		$right_animation.play("right_open")
	else:
		$right_animation.play("right_close")

func can_interact_with_left_drawer() -> bool:
	return not $left_animation.current_animation in ["left_open", "left_close"]

func can_interact_with_right_drawer() -> bool:
	return not $right_animation.current_animation in ["right_open", "right_close"]
