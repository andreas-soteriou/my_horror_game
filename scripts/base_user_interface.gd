class_name BaseUserInterface extends Control

@onready var info_text: Label = $informative_message/margin/panel/text
@onready var info_container: CenterContainer = $informative_message

func _ready() -> void:
	info_container.visible = false

func show_informative_message(info: String) -> void:
	info_container.visible = true
	info_text.text = info
	await get_tree().create_timer(3).timeout
	info_container.visible = false
