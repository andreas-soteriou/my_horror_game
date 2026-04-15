class_name Nightstand extends Node3D

var is_top_drawer_open: bool = false
var is_bottom_drawer_open: bool = false
@onready var top_drawer_animation: AnimationPlayer = $top_drawer_animation
@onready var bottom_drawer_animation: AnimationPlayer = $bottom_drawer_animation

func toggle_top_drawer() -> void:
	is_top_drawer_open = not is_top_drawer_open
	# Open top drawer
	if is_top_drawer_open:
		top_drawer_animation.play("open")
	else:
		top_drawer_animation.play("close")

func toggle_bottom_drawer() -> void:
	is_bottom_drawer_open = not is_bottom_drawer_open
	# Open bottom drawer
	if is_bottom_drawer_open:
		bottom_drawer_animation.play("open")
	else:
		bottom_drawer_animation.play("close")

func can_interact_with_top_drawer() -> bool:
	return not top_drawer_animation.current_animation in ["open", "close"]

func can_interact_with_bottom_drawer() -> bool:
	return not bottom_drawer_animation.current_animation in ["open", "close"]
