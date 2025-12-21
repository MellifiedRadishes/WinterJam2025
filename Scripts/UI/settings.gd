class_name Settings extends Control

@export var music_player: AudioStreamPlayer

@export var music_slider: HSlider

@export var sfx_slider: HSlider

func _set_music_player(new_music_player: AudioStreamPlayer) -> void:
	music_player = new_music_player
	music_slider.value = new_music_player.volume_linear
	sfx_slider.value = SFX.sfx_volume

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _exit_settings() -> void:
	queue_free()

func _set_music_volume(volume: float) -> void:
	music_player.volume_linear = volume

func _set_sfx_volume(volume: float) -> void:
	SFX.sfx_volume = volume
