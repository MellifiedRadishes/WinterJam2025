class_name NavRegion
extends NavigationRegion2D

@onready var gameplay: Gameplay = get_node("/root/Gameplay")

func _ready():
	gameplay.zeus().nav_region = self
	navigation_polygon.source_geometry_group_name = "navigation"
