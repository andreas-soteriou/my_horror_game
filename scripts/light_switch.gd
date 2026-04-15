class_name LightSwitch extends Node3D

@export var light_bulb: Node3D 
@export var switched_on_material: StandardMaterial3D
@export var switched_off_material: StandardMaterial3D

var is_switched_on: bool = false

func _ready() -> void:
	$light_switch.light_switch = self
	if light_bulb.name not in ["exterior_lighting", "exterior_lighting2"]:
		(light_bulb.get_node("light") as OmniLight3D).visible = false
		(light_bulb.get_node("bulb") as MeshInstance3D).material_override = switched_off_material
	else:
		(light_bulb.get_node("light") as OmniLight3D).visible = true 
		(light_bulb.get_node("bulb") as MeshInstance3D).material_override = switched_on_material


func toggle_light() -> void:
	is_switched_on = not is_switched_on

	#Light switches on
	if is_switched_on:
		(light_bulb.get_node("bulb") as MeshInstance3D).material_override = switched_on_material
		light_bulb.get_node("light").visible = true
		$animation.play("switch_on")
	else:
		(light_bulb.get_node("bulb") as MeshInstance3D).material_override = switched_off_material
		light_bulb.get_node("light").visible = false 
		$animation.play("switch_off")

func can_interact() -> bool:
	return not $animation.current_animation in ["switch_on", "switch_off"]
