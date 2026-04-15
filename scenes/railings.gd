extends Node3D
@export var railings_material: StandardMaterial3D

func _ready() -> void:
	for child in get_children():
		child.material_override = railings_material
