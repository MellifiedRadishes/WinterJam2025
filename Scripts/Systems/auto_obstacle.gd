class_name AutoObstacle
extends NavigationObstacle2D
@onready var gameplay: Gameplay = get_node("/root/Gameplay")

func _ready() -> void:
	gameplay.zeus().active_obstacles.append(self)

func _cleanup():
	gameplay.zeus().active_obstacles.erase(self)
	
