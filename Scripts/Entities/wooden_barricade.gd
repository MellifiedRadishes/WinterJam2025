class_name WoodenBarricade extends Node

@onready var gameplay: Gameplay = get_node("/root/Gameplay")

@onready var sprite: Sprite2D = get_node("../Sprite2D2")

@export_subgroup("Attributes")

@export var health : float = 100.0

@export_subgroup("Internal")

@export var immunity_frame : bool = false

@export var elapsed_immunity : float

@export var immunity_frame_duration : float = 0.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(_delta: float) -> void:
	var gray = clampf(1 - elapsed_immunity, 0, 1)
	sprite.self_modulate = Color(gray, gray, gray, 1)

func _physics_process(delta: float) -> void:
	if immunity_frame:
		elapsed_immunity -= delta
		if elapsed_immunity <= 0.0:
			immunity_frame = false

func _damage(damage: float) -> void:
	if !immunity_frame:
		health -= damage
		print(health)

		if health <= 0:
			get_parent().queue_free()
			gameplay.gameplay_camera().shake(0.32)

			var auto_obstacle = get_parent().get_child(2) as AutoObstacle
			auto_obstacle._cleanup()
			var nav_region_obstacle = get_parent().get_child(3) as NavRegionObstacle
			nav_region_obstacle._cleanup()

			gameplay.zeus()._regenerate_nav_mesh()
			pass

		immunity_frame = true
		elapsed_immunity = immunity_frame_duration
