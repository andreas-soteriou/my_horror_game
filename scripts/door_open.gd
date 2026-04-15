class_name DoorOpen extends DoorState


func enter() -> void:
	print("[DoorOpenState]: Entered")

func exit() -> void:
	print("[DoorOpenState]: Exited")

func get_state_name() -> String:
	return "door_open"

func on_player_interaction() -> void:
	state_machine.transition("door_closing")

func get_state_interaction_text() -> String:
	return "Close"