class_name SFX
extends Node

static var sfx_volume: float = 1.0

@export var _sfx: Dictionary

func play(sfx_name: String) -> void:
	var sound: AudioStream = _sfx.get(sfx_name)
	var sfx_node = AudioStreamPlayer.new()
	add_child(sfx_node)
	sfx_node.volume_linear = sfx_volume
	sfx_node.stream = sound
	sfx_node.play()
	sfx_node.finished.connect(func(): sfx_node.queue_free())
