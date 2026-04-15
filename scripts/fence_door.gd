class_name FenceDoor extends Node3D

@onready var animation: AnimationPlayer = $animation
@onready var hinge: Node3D = $hinge

var is_door_open: bool = false

func toggle_door() -> void:
	is_door_open = not is_door_open
	# Open fence door
	if is_door_open:
		animation.play("open")
	else:
		animation.play("close")

func can_interact() -> bool:
	return not animation.current_animation in ["open", "close"]

func show_message(ui: UserInteraction) -> void:
	if is_door_open:
		ui.show_interaction_with_label("Close")
	else:
		ui.show_interaction_with_label("Open")
