class_name DoorStateMachine extends Node

var states: Dictionary[String, DoorState]
var current_state: DoorState
@onready var door: Door = get_parent() 

func init() -> void:
	var s: Array[Node] = get_children()
	for state in s:
		states[state.get_state_name()] = state
		state.door = door
		state.state_machine = self
	current_state = s[0] 
	current_state.enter()
	print(states)

func _process(delta: float) -> void:
	current_state.update(delta)
	if current_state.get_state_name() in ["door_opening", "door_closing"]:
		door.can_interact = false
	else:
		door.can_interact = true
func _physics_process(delta: float) -> void:
	current_state.physics_update(delta)

func transition(next_state: String) -> void:
	if next_state not in ["door_idle", "door_opening", "door_open", "door_closing"]:
		print("Invalid state")
		return
	if next_state != current_state.get_state_name():
		current_state.exit()
		current_state = states.get(next_state)
		current_state.enter()
		
func _on_animation_finished(anim_name: StringName) -> void:
	current_state.on_animation_finished(anim_name)
