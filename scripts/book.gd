class_name Book extends Node3D

@onready var collider: StaticBody3D = $book_collider
@onready var cover: MeshInstance3D = $cover
@onready var pages: MeshInstance3D = $pages

func _ready() -> void:
	($book_collider as BookCollider).book = self
	($book_collider as BookCollider).book_marker = $marker
