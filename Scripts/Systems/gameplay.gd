class_name Gameplay
extends Node2D

func level_switcher() -> LevelSwitcher:
	return get_node("LevelSwitcher")

func gameplay_camera() -> GameplayCamera:
	return get_node("GameplayCamera")

func ui_layer() -> CanvasLayer:
	return get_node("UILayer")

func zeus() -> Zeus:
	return get_node("GameZeus")

func sfx() -> SFX:
	return get_node("SFX")

func timer_label() -> Label:
	return get_node("UILayer/TimerLabel")
