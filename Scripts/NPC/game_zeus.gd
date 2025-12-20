class_name Zeus extends Node

@export var active_enemies : Array[Zombie]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _freeze() -> void:
	for enemy in active_enemies:
		if enemy:
			enemy._freeze()
	pass
	
func _unfreeze() -> void:
	for enemy in active_enemies:
		if enemy:
			enemy._unfreeze()
	pass
