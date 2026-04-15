class_name UserInteraction extends Control

@onready var text_to_show: Label = $vbox/text 
@onready var panel_container: PanelContainer = $vbox/panel_container
@onready var vbox: VBoxContainer = $vbox

func _ready() -> void:
	# Initial state it's hidden
	visible = false

func show_interaction_with_label(label_text: String) -> void:
	visible = true
	text_to_show.visible = true
	text_to_show.text = label_text

func show_interaction_without_label() -> void:
	visible = true
	text_to_show.visible = false
	text_to_show.text = ""
