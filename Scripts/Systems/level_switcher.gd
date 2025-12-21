class_name LevelSwitcher
extends Node

@export var default_level: PackedScene
var level_scene: PackedScene
var level: Node2D

func _ready() -> void:
	switch_level(default_level)

func switch_level(new_level: PackedScene) -> void:
	if level:
		level.queue_free()
	level_scene = new_level
	level = new_level.instantiate()
	add_child(level)

func restart() -> void:
	switch_level(level_scene)

func proceed() -> void:
	restart()
