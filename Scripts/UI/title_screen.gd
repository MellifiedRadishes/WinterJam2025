class_name TitleScreen
extends Control

@export var music: AudioStream

var music_player: AudioStreamPlayer

@export var gameplay_scene: PackedScene

@export var settings_scene: PackedScene

func _ready() -> void:
	music_player = AudioStreamPlayer.new()
	add_sibling.call_deferred(music_player)
	music_player.stream = music
	music_player.play.call_deferred()

func start_game() -> void:
	var gameplay: Gameplay = gameplay_scene.instantiate()
	add_sibling.call_deferred(gameplay)
	queue_free()
	
func settings() -> void:
	var new_scene = settings_scene.instantiate()
	add_child(new_scene)
	new_scene._set_music_player(music_player)
