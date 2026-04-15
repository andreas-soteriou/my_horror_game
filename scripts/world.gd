extends Node3D

@export var house_porch_staircase_material: StandardMaterial3D
@export var house_porch_staircase: MeshInstance3D 
@export var closet: Node3D

func _ready() -> void:
	$Player.closet_interaction = closet
