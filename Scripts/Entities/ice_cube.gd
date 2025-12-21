class_name IceCube extends Sprite2D

var thaw_freeze_duration = 2

var thawing = false

var elapsed_duration = 0.0

@export var on_start = false

func _ready() -> void:
	if !on_start:
		texture = load("res://Art/Player/icecube.png")
		modulate.a = 0.0
		z_index = 10
		elapsed_duration = 0.0
	else:
		thawing = false
		elapsed_duration = thaw_freeze_duration

func _process(delta: float) -> void:
	if thawing:
		if elapsed_duration <= 0:
			queue_free()
			
		elapsed_duration -= delta
		modulate.a = elapsed_duration / thaw_freeze_duration
	else:
		if thaw_freeze_duration <= elapsed_duration:
			return
			
		elapsed_duration += delta
		modulate.a = elapsed_duration / thaw_freeze_duration

func _set_thawing(new_thawing: bool) -> void:
	thawing = new_thawing
