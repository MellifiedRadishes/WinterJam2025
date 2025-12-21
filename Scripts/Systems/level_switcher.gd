class_name LevelSwitcher
extends Node

@export var levels: Array[PackedScene]
@onready var level_index: int = 0

var level: Node2D

func _ready() -> void:
	switch_level(levels[0])

func switch_level(new_level: PackedScene) -> void:
	if level:
		level.queue_free()
	level = new_level.instantiate()
	add_child(level)

func restart() -> void:
	switch_level(levels[level_index])

func proceed() -> void:
	level_index += 1
	if level_index >= len(levels):
		return
	switch_level(levels[level_index])
