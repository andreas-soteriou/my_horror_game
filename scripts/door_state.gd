class_name DoorState extends State

var state_machine: DoorStateMachine
var door: Door

# This function gets called when the state enters
func enter() -> void:
	pass

# This function gets called when the state exits
func exit() -> void:
	pass

# This function gets called every frame of the state 
func update(_delta: float) -> void:
	pass

# This function gets called every physics frame of the state
func physics_update(_delta: float) -> void:
	pass

# This function returns the name of the state
func get_state_name() -> String:
	return "" 

func on_animation_finished(_anim_name: String) -> void:
	pass

func on_player_interaction() -> void:
	pass
func get_state_interaction_text() -> String:
	return ""