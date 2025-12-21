class_name NavRegionObstacle 
extends NavigationRegion2D

@onready var gameplay: Gameplay = get_node("/root/Gameplay")

func _ready():
	gameplay.zeus().nav_region_obstacles.append(self)
	navigation_polygon.source_geometry_group_name = "navigation"

func _cleanup():
	gameplay.zeus().nav_region_obstacles.erase(self)
