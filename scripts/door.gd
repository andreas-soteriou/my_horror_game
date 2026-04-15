class_name Door extends Node3D

@onready var door_animation: AnimationPlayer = $animation
@onready var hinge: Node3D = $hinge
@onready var state_machine: DoorStateMachine = $DoorStateMachine
var can_interact: bool = true

func _ready() -> void:
	state_machine.init()	
	$hinge/Cube/door.door = self

func open_door_animation() -> void:
	door_animation.play("door_open")

func close_door_animation() -> void:
	door_animation.play("door_close")
