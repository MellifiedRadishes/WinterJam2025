class_name AutoObstacle
extends NavigationObstacle2D

func _ready() -> void:
	var gameplay: Gameplay = $/root/Gameplay
	gameplay.zeus().active_obstacles.append(self)
