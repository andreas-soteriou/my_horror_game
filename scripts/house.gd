extends Node3D

@onready var spawn_positions: Array[Node] = get_tree().get_nodes_in_group("spawn_positions")

var selected_spawn_position: Marker3D
var book_scene: PackedScene = preload("res://scenes/book3.tscn")

func _ready() -> void:
	# This is the spawn position of the book. Instantiate the book to that position's parent
	selected_spawn_position = spawn_positions[randi_range(0, spawn_positions.size() - 1)]
	var book: Book = book_scene.instantiate()
	selected_spawn_position.get_parent().add_child(book)
	selected_spawn_position.get_parent().get_node("book").position = selected_spawn_position.position
	if selected_spawn_position.get_parent().get_parent() is Drawer:
		book.scale = Vector3(0.7, 0.7, 0.7)
	elif selected_spawn_position.get_parent().get_parent() is Nightstand:
		book.scale = Vector3(1.4, 1.4, 1.4)	
	else:
		book.scale = Vector3.ONE
