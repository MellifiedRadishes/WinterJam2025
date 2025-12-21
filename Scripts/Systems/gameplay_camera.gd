class_name GameplayCamera
extends Camera2D

var player: Player

@onready var gameplay: Gameplay = get_node("/root/Gameplay")

@onready var shake_factor: float = 0.0

var target_position: Vector2

func _process(delta: float) -> void:
	var shake_rot: float = randf_range(0, TAU)
	var shake_mag: float = randf_range(6, 12)
	var shake_vector: Vector2 = shake_factor * shake_mag * Vector2.from_angle(shake_rot)
	shake_factor = minf(shake_factor, 1.0)

	if gameplay.zeus().current_state == Zeus.FreezeState.PLAYERONLY:
		target_position += Input.get_vector("Left", "Right", "Up", "Down") * delta * 250.0
	else:
		target_position = player.global_position
	global_position = target_position + shake_vector

	shake_factor -= delta
	if shake_factor <= 0:
		shake_factor = 0

func shake(amount: float) -> void:
	shake_factor += amount
