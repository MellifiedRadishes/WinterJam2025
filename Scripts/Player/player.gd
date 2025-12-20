class_name Player extends CharacterBody2D

@onready var gameplay: Gameplay = $/root/Gameplay
@export var move_speed : float = 144.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gameplay.gameplay_camera().player = self

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	if event is InputEventJoypadMotion or event is InputEventJoypadButton:
		if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			rotation = PI
		Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	else:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _physics_process(_delta: float) -> void:

	"""
	Movement UP/DOWN/LEFT/RIGHT
	"""
	var direction : Vector2 = Vector2.ZERO
	direction.x = Input.get_action_strength("Right") - Input.get_action_strength("Left")
	direction.y = Input.get_action_strength("Down") - Input.get_action_strength("Up")

	velocity = direction * move_speed
	move_and_slide()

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
	pass
