class_name Footprint extends Sprite2D

var footprint_duration = 8.0

var elapsed_duration = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	texture = load("res://Art/Player/footprint_temp.png")
	z_index = -1
	elapsed_duration = footprint_duration

func _flip_footprint():
	flip_h = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if elapsed_duration <= 0:
		queue_free()
			
	elapsed_duration -= delta
	modulate.a = elapsed_duration / footprint_duration
