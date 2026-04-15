class_name Bookshelf extends Node3D

var is_bookshelf_open: bool = false


func toggle_bookshelf() -> void:
	is_bookshelf_open = not is_bookshelf_open
	# Open bookshelf
	if is_bookshelf_open:
		$animation.play("move_off_position")
	else:
		$animation.play("move_to_position")

func can_interact() -> bool:
	return not $animation.current_animation in ["move_off_position", "move_to_position", "open", "close"]
