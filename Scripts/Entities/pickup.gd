class_name Pickup
extends Node

@export var item: InventoryItem

@onready var sprite: Sprite2D = $Sprite2D
@onready var collider: Area2D = $Area2D
@onready var collision_shape: CollisionShape2D = $Area2D/CollisionShape2D

@onready var gameplay: Gameplay = get_node("/root/Gameplay")

func _ready() -> void:
	var rect: RectangleShape2D = collision_shape.shape
	rect.size = item.pickup_sprite.get_size() * 1.8
	sprite.texture = item.pickup_sprite

func hit(body: Node2D) -> void:
	if body.is_in_group(&"player"):
		var player: Player = body
		player.inventory.add_item(item)
		gameplay.sfx().play("pickup")
		queue_free()
