extends CharacterBody3D


const SPEED = 2.5
const JUMP_VELOCITY = 3 
const SENSITIVITY = 0.0025

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/camera
@onready var raycast: RayCast3D = $Head/camera/raycast
@onready var ui: UserInteraction = $user_interaction
@onready var interactables = self.get_tree().get_nodes_in_group("interactables").map(func (interactable: Node): return interactable.name)
@onready var item_held: Node3D = $Head/camera/item_held 
@onready var height: float = $collider.shape.height
@export  var base_user_interface: BaseUserInterface

var current_collider: Node3D = null
var closet_interaction: Node3D
var is_crouching: bool = false
var crouch_height: float = 0.5
var info_count: int = 0
var picked_items: Dictionary[String, Dictionary] = {
	"book": {
		"scene": preload("res://scenes/book3.tscn"),
		"has_picked": false,
		"material_1": preload("res://assets/materials/book_picked_1.tres"),
		"material_2": preload("res://assets/materials/book_picked_2.tres"),
		"item_position": Vector3(0.82, -0.582, -0.525),
		"item_rotation": Vector3(30.0, -180.0, 0.0),
		"item_scale": Vector3(0.5, 0.5, 0.5)
	},
}

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
func _process(_delta: float) -> void:
	current_collider = raycast.get_collider()
	if not current_collider or (current_collider and current_collider.name not in interactables):
		ui.visible = false
	handle_interaction(current_collider)
	light_switch_collider_handler(current_collider)
	handle_drawer_interaction(current_collider)
	bookshelf_interaction_handler(current_collider)
	closet_interaction_handler(current_collider)
	nightstand_interaction_handler(current_collider)
	book_item_handler(current_collider)
	carpet_interaction_handler(current_collider)
	fence_door_interaction_handler(current_collider)	

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	# Crouching
	if Input.is_action_just_pressed("crouch") and is_on_floor() and not is_crouching:
		print("collider before crouch: " +str(($collider as CollisionShape3D).shape.radius))
		var target_height: float = max(crouch_height, $collider.shape.radius * 2)
		($collider.shape).height = target_height 
		is_crouching = true
		print("collider after crouch: " +str(($collider as CollisionShape3D).shape.radius))
	elif Input.is_action_just_pressed("crouch") and is_crouching:
		print("collider before crouch: " +str(($collider as CollisionShape3D).shape.radius))
		var tween: Tween = create_tween()
		tween.tween_property($collider, "shape:height", height, 0.3)
		is_crouching = false
		print("collider after crouch: " +str(($collider as CollisionShape3D).shape.radius))

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_direction: Vector2 = Input.get_vector("left", "right", "forward", "backward")
	var direction := (transform.basis * Vector3(input_direction.x, 0, input_direction.y)).normalized()

	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * SENSITIVITY)
		head.rotate_x(-event.relative.y * SENSITIVITY)
		$Flashlight.rotate_x(-event.relative.y * SENSITIVITY)
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-90), deg_to_rad(90))
		$Flashlight.rotation.x = clamp($Flashlight.rotation.x, deg_to_rad(-90), deg_to_rad(90))

func handle_interaction(collider: Node3D) -> void:
	if collider and collider.name == "door":
		var text: String = (collider as DoorCollider).door.state_machine.current_state.get_state_interaction_text()
		if collider.door.can_interact:
			ui.show_interaction_with_label(text)	
		else:
			ui.visible = false	

		var relevant_marker: Marker3D
		var outside_marker_distance: float = global_transform.origin.distance_to(current_collider.outside_marker.global_transform.origin)
		var inside_marker_distance: float = global_transform.origin.distance_to(current_collider.inside_marker.global_transform.origin)
		if outside_marker_distance < inside_marker_distance:
			relevant_marker = current_collider.outside_marker
		else:
			relevant_marker = current_collider.inside_marker

		var viewport_pos: Vector2 = camera.unproject_position(relevant_marker.global_transform.origin)
		ui.vbox.global_position = viewport_pos
		ui.vbox.global_position.y -= (ui.vbox as VBoxContainer).size.y / 2
		ui.vbox.global_position.x -= (ui.vbox as VBoxContainer).size.x / 2

		if Input.is_action_just_pressed("interact"):
			(collider as DoorCollider).door.state_machine.current_state.on_player_interaction()
	
func light_switch_collider_handler(collider: Node3D) -> void:
	# The player points toward a light switch
	if collider and collider.name == "light_switch":
		if (collider.light_switch as LightSwitch).can_interact():
			ui.show_interaction_without_label()
		else:
			ui.visible = false

		var viewport_pos: Vector2 = camera.unproject_position(collider.get_node("marker").global_transform.origin)
		
		ui.vbox.global_position = viewport_pos
		ui.vbox.global_position.y -= ui.vbox.size.y / 2
		ui.vbox.global_position.x -= ui.vbox.size.x / 2 
	
		if Input.is_action_just_pressed("interact") and collider.light_switch.can_interact():
			collider.light_switch.toggle_light()
func handle_drawer_interaction(collider: Node3D) -> void:
	if collider and collider.name in ["left_drawer", "right_drawer"]:
		var viewport_pos: Vector2 
		if (collider.name == "left_drawer" and (collider.drawer as Drawer).can_interact_with_left_drawer()) or (collider.name == "right_drawer" and (collider.drawer as Drawer).can_interact_with_right_drawer()):
			ui.show_interaction_without_label()
		else:
			ui.visible = false
			
		if collider.name == "left_drawer":
			viewport_pos = camera.unproject_position(collider.drawer.get_node("left/left_drawer_marker").global_transform.origin)
		elif collider.name == "right_drawer":
			viewport_pos = camera.unproject_position(collider.drawer.get_node("right/right_drawer_marker").global_transform.origin)
		ui.vbox.global_position = viewport_pos	
		ui.vbox.global_position -= Vector2(ui.vbox.size.x / 2, ui.vbox.size.y / 2)
		
		if collider.name == "left_drawer" and Input.is_action_just_pressed("interact") and collider.drawer.can_interact_with_left_drawer():
			collider.drawer.toggle_left_drawer()
		elif collider.name == "right_drawer" and Input.is_action_just_pressed("interact") and collider.drawer.can_interact_with_right_drawer():
			collider.drawer.toggle_right_drawer()

func bookshelf_interaction_handler(collider: Node3D) -> void:
	if collider and collider.name == "bookshelf":
		if (collider.get_parent().get_parent().get_parent() as Bookshelf).can_interact():
			ui.show_interaction_without_label()
		else:
			ui.visible = false
			
		var viewport_pos: Vector2 
		viewport_pos = camera.unproject_position(collider.get_parent().get_parent().get_node("marker").global_transform.origin)
		ui.vbox.global_position = Vector2(viewport_pos.x - ui.vbox.size.x / 2, viewport_pos.y - ui.vbox.size.y / 2)
	
		if Input.is_action_just_pressed("interact") and (collider.get_parent().get_parent().get_parent() as Bookshelf).can_interact():
			collider.get_parent().get_parent().get_parent().toggle_bookshelf()
func closet_interaction_handler(collider: Node3D) -> void:
	if collider and collider.name in ["left_closet", "right_closet"]:
		if (collider.name == "left_closet" and (collider as ClosetCollider).closet.can_interact_with_left_door()) or (collider.name == "right_closet" and (collider as ClosetCollider).closet.can_interact_with_right_door()):
			ui.show_interaction_without_label()
		else:
			ui.visible = false

		var viewport_pos: Vector2

		if collider.name == "left_closet":
			viewport_pos = camera.unproject_position(collider.closet.get_node("left_hinge/left_marker").global_transform.origin)
		elif collider.name == "right_closet":
			viewport_pos = camera.unproject_position(collider.closet.get_node("right_hinge/right_marker").global_transform.origin)
		ui.vbox.global_position = viewport_pos	
		ui.vbox.global_position -= Vector2(ui.vbox.size.x / 2, ui.vbox.size.y / 2)
		
		if collider.name == "left_closet" and Input.is_action_just_pressed("interact") and collider.closet.can_interact_with_left_door():
			collider.closet.toggle_left_door()
		elif collider.name == "right_closet" and Input.is_action_just_pressed("interact") and collider.closet.can_interact_with_right_door():
			collider.closet.toggle_right_door()

func nightstand_interaction_handler(collider: Node3D) -> void:
	if collider and collider.name in ["top_drawer", "bottom_drawer"]:
		if (collider.name == "top_drawer" and (collider as NightstandCollider).nightstand.can_interact_with_top_drawer()) or (collider.name == "bottom_drawer" and (collider as NightstandCollider).nightstand.can_interact_with_bottom_drawer()):
			ui.show_interaction_without_label()
		else:
			ui.visible = false
		
		var viewport_pos: Vector2

		if collider.name == "top_drawer":
			viewport_pos = camera.unproject_position(collider.nightstand.get_node("top_drawer/top_marker").global_transform.origin)
		elif collider.name == "bottom_drawer":
			viewport_pos = camera.unproject_position(collider.nightstand.get_node("bottom_drawer/bottom_marker").global_transform.origin)

		ui.vbox.global_position = viewport_pos	
		ui.vbox.global_position -= Vector2(ui.vbox.size.x / 2, ui.vbox.size.y / 2)
		
		if collider.name == "top_drawer" and Input.is_action_just_pressed("interact") and collider.nightstand.can_interact_with_top_drawer():
			collider.nightstand.toggle_top_drawer()
		elif collider.name == "bottom_drawer" and Input.is_action_just_pressed("interact") and collider.nightstand.can_interact_with_bottom_drawer():
			collider.nightstand.toggle_bottom_drawer()

func book_item_handler(collider: Node3D) -> void:
	if collider and collider is BookCollider:
		ui.show_interaction_with_label("Pick up book")
		var viewport_pos: Vector2 = camera.unproject_position((collider as BookCollider).book_marker.global_transform.origin)
		ui.vbox.global_position = viewport_pos
		ui.vbox.global_position -= Vector2(ui.vbox.size.x / 2, ui.vbox.size.y / 2)
		if Input.is_action_just_pressed("interact"):
			(collider as BookCollider).book.queue_free()
			picked_items["book"]["has_picked"] = true	
			var new_book: Book = (picked_items["book"]["scene"] as PackedScene).instantiate()
			new_book.rotation_degrees = Vector3.ZERO
			item_held.add_child(new_book)
			# item_held.position = picked_items["book"]["item_position"]
			item_held.rotation_degrees = picked_items["book"]["item_rotation"]
			item_held.scale = picked_items["book"]["item_scale"]
			new_book.cover.material_override = picked_items["book"]["material_1"]
			new_book.pages.material_override = picked_items["book"]["material_2"]
			(new_book.collider.get_child(0) as CollisionShape3D).set_deferred("disabled", true)

			if not item_held.visible:
				item_held.visible = true
			(item_held as ItemHeld).animation.play("reveal")
func carpet_interaction_handler(collider: Node3D) -> void:
	if collider and collider.name == "carpet_collider":
		if collider.get_parent().get_parent().get_parent().can_interact():
			ui.show_interaction_with_label("Move carpet")
		else:
			ui.visible = false

		var viewport_pos: Vector2 = camera.unproject_position(collider.get_parent().get_parent().get_node("marker").global_transform.origin)
		ui.vbox.global_position = viewport_pos
		ui.vbox.global_position -= Vector2(ui.vbox.size.x / 2, ui.vbox.size.y / 2)
		if Input.is_action_just_pressed("interact") and collider.get_parent().get_parent().get_parent().can_interact():
			collider.get_parent().get_parent().get_parent().toggle_carpet()
func fence_door_interaction_handler(collider: Node3D) -> void:
	if collider and collider.name in ["fence_door_collider", "fence_door_collider_broken"]:
		if collider.get_parent().get_parent().can_interact():
			collider.get_parent().get_parent().show_message(ui)
		else:
			ui.visible = false
		var viewport_pos: Vector2 = camera.unproject_position(collider.get_parent().get_node("marker").global_transform.origin)
		ui.vbox.global_position = viewport_pos
		ui.vbox.global_position -= Vector2(ui.vbox.size.x / 2, ui.vbox.size.y / 2)
		if Input.is_action_just_pressed("interact") and collider.get_parent().get_parent().can_interact():
			if collider.name == "fence_door_collider":
				collider.get_parent().get_parent().toggle_door()	
			elif collider.name == "fence_door_collider_broken":
				base_user_interface.show_informative_message("It won't budge...")	
