extends Node3D

@onready var animation: AnimationPlayer = $animation
var is_carpet_moved: bool

func can_interact() -> bool:
	return not animation.current_animation in ["move_carpet", "place_carpet"]

func toggle_carpet() -> void:
	is_carpet_moved = not is_carpet_moved
	# Move the carpet
	if is_carpet_moved:
		animation.play("move_carpet")
	else:
		animation.play("place_carpet")
