class_name PenguinMine
extends Node2D

@export var max_proximity: float
@export var max_timer: float
@export var explosion: PackedScene

@onready var timer = max_timer

@onready var gameplay: Gameplay = get_node("/root/Gameplay")
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func explode() -> void:
	var explosion_node: Node2D = explosion.instantiate()
	add_sibling(explosion_node)
	explosion_node.global_position = global_position
	gameplay.gameplay_camera().shake(1.0)
	gameplay.sfx().play("explosion")
	queue_free()

func _process(delta: float) -> void:
	if gameplay.zeus().current_state == Zeus.FreezeState.ENEMIESONLY:
		var enemies = gameplay.zeus().active_enemies
		var closest_enemy_distance: float = INF
		for enemy: Node2D in enemies:
			if not enemy:
				continue
			var distance: float = enemy.global_position.distance_to(global_position)
			if distance < closest_enemy_distance:
				closest_enemy_distance = distance
		if closest_enemy_distance < max_proximity:
			timer -= delta
			sprite.animation = "beep"
		else:
			sprite.animation = "default"

	if timer <= 0.0:
		explode()
