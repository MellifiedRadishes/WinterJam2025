class_name Player extends CharacterBody2D

@onready var inventory: Inventory = $Inventory

@onready var sprite: Sprite2D = $Sprite2D

@onready var placing_item: Node2D = null

@onready var arms: Node2D = $Arms

@onready var gameplay: Gameplay = $/root/Gameplay

@onready var gift_bag: GiftBag = null

@export var topdown_sprite : Texture2D

@export_subgroup("Attributes")

@export var health : float = 100.0

@export var move_speed : float = 160.0

@export var move_speed_with_bag: float = 144.0

@export_subgroup("Internal")

@export var immunity_frame : bool = false

@export var elapsed_immunity : float

@export var immunity_frame_duration : float = 0.5

@export var active : bool = true

@export var gift_bag_scene: PackedScene

@export var ice_cube: IceCube

@export_subgroup("Footprints")

var right_footprint: bool

var last_position: Vector2

var distance_since_last_footprint: float = 0.0

@export var footprint_distance_threshold: float = 50.0

# The distance from the player origin where we place the footprints
var footprint_offset: float = 40.0

# The size of the footprints
var footprint_scale: Vector2 = Vector2(0.25, 0.25)

func _ready() -> void:
	gameplay.gameplay_camera().player = self
	gameplay.zeus().player = self
	gameplay.zeus().start_level()
	
	last_position = global_position
	right_footprint = true if randi() % 2 == 0 else false

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Place") and placing_item:
		var old_transform = placing_item.global_transform
		arms.remove_child(placing_item)
		add_sibling(placing_item)
		placing_item.global_transform = old_transform
		if placing_item.has_method("done_placing"):
			placing_item.done_placing()
		placing_item = null
		gameplay.sfx().play("place")
		gameplay.gameplay_camera().shake(0.08)
		
	if Input.is_action_just_pressed("DropBag") and not gift_bag:
		drop_bag()

func drop_bag() -> void:
	gift_bag = gift_bag_scene.instantiate()
	gift_bag.global_position = global_position
	add_sibling(gift_bag)
	sprite.texture = topdown_sprite

func _input(event: InputEvent) -> void:
	if event is InputEventJoypadMotion or event is InputEventJoypadButton:
		if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			rotation = PI
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	else:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _physics_process(delta: float) -> void:
	"""
	Elapse Immunity Frame
	Early return if frozen
	"""
	if immunity_frame:
		elapsed_immunity -= delta
		if elapsed_immunity <= 0.0:
			immunity_frame = false

	if !active:
		return

	"""
	Movement UP/DOWN/LEFT/RIGHT
	"""
	var direction : Vector2 = Vector2.ZERO
	direction.x = Input.get_action_strength("Right") - Input.get_action_strength("Left")
	direction.y = Input.get_action_strength("Down") - Input.get_action_strength("Up")

	var speed = move_speed if gift_bag else move_speed_with_bag
	velocity = direction * speed * delta
	move_and_collide(velocity)

	"""
	Look UP/DOWN/LEFT/RIGHT
	"""
	var look_direction : Vector2 = Vector2.ZERO
	look_direction.x = Input.get_action_strength("LookRight") - Input.get_action_strength("LookLeft")
	look_direction.y = Input.get_action_strength("LookDown") - Input.get_action_strength("LookUp")

	if !look_direction.is_equal_approx(Vector2.ZERO):
		rotation = look_direction.angle()
	elif Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
		var mouse_position: Vector2 = get_global_mouse_position()
		look_at(mouse_position)

	if immunity_frame:
		elapsed_immunity -= delta
		if elapsed_immunity <= 0.0:
			immunity_frame = false
			
	"""
	Footprints
	"""
	distance_since_last_footprint += last_position.distance_to(global_position)
	last_position = global_position
	
	if distance_since_last_footprint >= footprint_distance_threshold:
		var footprint = Footprint.new()
		get_tree().current_scene.add_child(footprint)
		gameplay.zeus().footprints.append(footprint)
		
		footprint.global_rotation = rotation + PI / 2
		footprint.scale = footprint_scale
		var forward_vector = Vector2(cos(rotation), sin(rotation))
		
		if right_footprint:
			footprint._flip_footprint()
			var right = Vector2(-forward_vector.y, forward_vector.x)
			footprint.global_position = global_position + right * footprint_offset
		else:
			var left = Vector2(forward_vector.y, -forward_vector.x)
			footprint.global_position = global_position + left * footprint_offset
			
		right_footprint = !right_footprint
		distance_since_last_footprint = 0

func _damage(damage: float) -> void:
	if !immunity_frame:
		health -= damage
		print(health)
		immunity_frame = true
		elapsed_immunity = immunity_frame_duration

func _freeze() -> void:
	inventory.clear()
	if not gift_bag:
		drop_bag()
	active = false

func _unfreeze() -> void:
	active = true
