class_name GiftTurret
extends Node2D

@onready var rotator: GiftTurretRotator = $Swivel

func done_placing() -> void:
	rotator.active = true
