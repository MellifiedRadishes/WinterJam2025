class_name Explosion
extends Node2D

@export var max_timer: float
@export var damage: float

@onready var hit_objects: Array[Node2D] = []
@onready var timer = max_timer

func _physics_process(_delta: float) -> void:
	for body in $Area2D.get_overlapping_bodies():
		if body is Zombie:
			if not body in hit_objects:
				hit_objects.append(body)
				var zombie: Zombie = body
				zombie.health -= damage

func _process(delta: float) -> void:
	timer -= delta
	if timer <= 0.0:
		queue_free()
