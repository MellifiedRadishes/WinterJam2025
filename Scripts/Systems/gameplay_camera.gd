class_name GameplayCamera
extends Camera2D

var player: Player

func _process(_delta: float) -> void:
	global_position = player.global_position
