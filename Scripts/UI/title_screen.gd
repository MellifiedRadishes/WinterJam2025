class_name TitleScreen
extends Control

@export var music: AudioStream

@export var gameplay_scene: PackedScene

func _ready() -> void:
	var music_player: AudioStreamPlayer = AudioStreamPlayer.new()
	add_sibling.call_deferred(music_player)
	music_player.stream = music
	music_player.play.call_deferred()

func start_game() -> void:
	var gameplay: Gameplay = gameplay_scene.instantiate()
	add_sibling.call_deferred(gameplay)
	queue_free()
