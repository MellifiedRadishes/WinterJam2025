class_name GiftBag
extends Node

@export var max_health: float

@export var max_immunity_time: float = 0.2

@onready var health: float = max_health

@onready var immunity_time: float = 0.0

@onready var collider: StaticBody2D = $StaticBody2D

@onready var gameplay: Gameplay = get_node("/root/Gameplay")

func _physics_process(delta: float) -> void:
	immunity_time -= delta
	var gray = clampf(1 - immunity_time, 0, 1)
	$Sprite2D.self_modulate = Color(gray, gray, gray, 1)
	if immunity_time <= 0 and health > 0.0:
		for body in $Area2D.get_overlapping_bodies():
			if body is Zombie:
				var zombie: Zombie = body
				health -= zombie.damage
				immunity_time = max_immunity_time
				if health <= 0.0:
					gameplay.zeus().fail()
				break
