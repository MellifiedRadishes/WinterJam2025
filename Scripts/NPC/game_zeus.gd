class_name Zeus extends Node

@export_subgroup("Level Settings")

@export var initial_state : FreezeState

@export var all_freeze_state_duration : float

@export var playeronly_freeze_state_duration : float

@export var enemiesonly_freeze_state_duration : float

@export_subgroup("Internal")

@export var current_state : FreezeState

var player : Player

var active_enemies : Array[Zombie]

var active_obstacles: Array[NavigationObstacle2D]

var nav_region : NavigationRegion2D

enum FreezeState {
	NONE,
	PLAYERONLY,
	ENEMIESONLY,
	ALL
}

func _ready() -> void:
	_switch_freeze_state(initial_state)
	pass

func _switch_freeze_state(state: FreezeState) -> void:
	current_state = state

	match state:
		FreezeState.ALL:
			_handle_freeze_state_set_all()
			pass

		FreezeState.ENEMIESONLY:
			_handle_freeze_state_set_enemiesonly()
			pass

		FreezeState.PLAYERONLY:
			_handle_freeze_state_set_playeronly()
			pass

		_:
			pass

func global_vertices(obstacle: NavigationObstacle2D) -> PackedVector2Array:
	var vertices: PackedVector2Array = []
	for vertex in obstacle.vertices:
		vertices.append(obstacle.to_global(vertex))
	print(vertices)
	return vertices

func _handle_freeze_state_set_all() -> void:
	_freeze()
	_wait_freeze_state_elapsed(all_freeze_state_duration, FreezeState.ENEMIESONLY)

func _handle_freeze_state_set_enemiesonly() -> void:
	_freeze()
	player._unfreeze()
	_wait_freeze_state_elapsed(enemiesonly_freeze_state_duration, FreezeState.PLAYERONLY)

func _handle_freeze_state_set_playeronly() -> void:
	var source_geometry = NavigationMeshSourceGeometryData2D.new()
	
	for obstacle: NavigationObstacle2D in active_obstacles:
		source_geometry.add_projected_obstruction(global_vertices(obstacle), true)

	var new_nav_mesh := NavigationPolygon.new()
	NavigationServer2D.bake_from_source_geometry_data(new_nav_mesh, source_geometry)
	nav_region.navigation_polygon = new_nav_mesh
	nav_region.bake_navigation_polygon()
	
	_unfreeze()
	player._freeze()
	
	_wait_freeze_state_elapsed(playeronly_freeze_state_duration, FreezeState.ENEMIESONLY)

func _wait_freeze_state_elapsed(duration: float, next_freeze_state : FreezeState) -> void:
	await get_tree().create_timer(duration).timeout
	_switch_freeze_state(next_freeze_state)

func _freeze() -> void:
	for enemy in active_enemies:
		if enemy:
			enemy._freeze()

func _unfreeze() -> void:
	for enemy in active_enemies:
		if enemy:
			enemy._unfreeze()
