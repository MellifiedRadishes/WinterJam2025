class_name GiftTurretRotator
extends Node2D

@onready var gameplay: Gameplay = $/root/Gameplay
@onready var raycast: RayCast2D = $RayCast2D

@onready var active = false

@export var damage: float

@export var max_timer: float

@onready var timer = randf_range(0, max_timer)

@onready var sprite = $AnimatedSprite2D

var enemies_present: bool

func _ready() -> void:
	sprite.rotation = 0

func shoot() -> void:
	var collided: Node2D = raycast.get_collider()
	if collided is Zombie:
		var zombie: Zombie = collided
		zombie.health -= damage
	sprite.play("shoot")
	gameplay.sfx().play("shot")
	gameplay.gameplay_camera().shake(0.12)

func _process(delta: float) -> void:
	if gameplay.zeus().current_state == Zeus.FreezeState.PLAYERONLY:
		timer -= delta
	if timer <= 0.0 and enemies_present:
		shoot()
		timer = max_timer * randf_range(0.98, 1.03)

func _physics_process(_delta: float) -> void:
	if not active:
		return

	var closest_enemy: Node2D = null
	var closest_enemy_distance: float = INF
	for enemy: Zombie in gameplay.zeus().active_enemies:
		if enemy:
			var distance: float = enemy.global_position.distance_to(global_position)
			if distance < closest_enemy_distance:
				closest_enemy_distance = distance
				closest_enemy = enemy
	if closest_enemy:
		enemies_present = true
		look_at(closest_enemy.global_position)
		sprite.rotation_degrees = 90
	else:
		enemies_present = false
