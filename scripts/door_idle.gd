class_name DoorIdle extends DoorState 

func enter() -> void:
	print("[DoorIdleState]: Entered")
func exit() -> void:
	print("[DoorIdleState]: Exited")

func get_state_name() -> String:
	return "door_idle"

func on_player_interaction() -> void:
	state_machine.transition("door_opening")

func get_state_interaction_text() -> String:
	return "Open"
