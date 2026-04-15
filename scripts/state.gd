class_name State extends Node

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
