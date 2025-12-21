class_name Zeus extends Node

@export_subgroup("Level Settings")

@export var initial_state : FreezeState

@export var all_freeze_state_duration : float

@export var enemiesonly_freeze_state_duration : Array[float]

@export var playeronly_freeze_state_duration : Array[float]

@export_subgroup("Internal")

@export var current_state : FreezeState

var player : Player

var active_enemies : Array[Zombie]

var active_obstacles: Array[NavigationObstacle2D]

var nav_region : NavigationRegion2D

var nav_region_obstacles : Array[NavigationRegion2D]

@export var footprints : Array[Footprint]

@onready var failed: bool = false

var game_timer: float

@onready var gameplay: Gameplay = get_node("/root/Gameplay")

"""
The current match state: who is currently frozen in place?
Set to START_ENEMIESONLY for initial
"""
enum FreezeState {
	NONE,
	PLAYERONLY,
	START_PLAYERONLY,
	ENEMIESONLY,
	START_ENEMIESONLY,
	START_ALL,
	ALL
}

func _ready() -> void:
	start_level()

func _process(delta: float) -> void:
	game_timer -= delta
	var mins: float = floor(game_timer / 60)
	gameplay.timer_label().text = "%02d:%02d" % [mins, game_timer - 60 * mins]

	if Input.is_action_just_pressed("SkipLevel"):
		gameplay.level_switcher().proceed()

	if game_timer <= 0:
		match current_state:
			FreezeState.PLAYERONLY:
				_switch_freeze_state(FreezeState.ALL)
				pass

			FreezeState.ENEMIESONLY:
				_switch_freeze_state(FreezeState.START_PLAYERONLY)
				pass

			FreezeState.ALL:
				if failed:
					gameplay.level_switcher().restart()
				else:
					gameplay.level_switcher().proceed()
				pass
				
			_:
				pass

func end_level() -> void:
	active_enemies.clear()
	active_obstacles.clear()
	nav_region_obstacles.clear()

func start_level() -> void:
	gameplay = get_node("/root/Gameplay")
	
	for footprint in footprints:
		if footprint:
			footprint.queue_free()
		
	failed = false
	_switch_freeze_state(initial_state)

func fail() -> void:
	failed = true
	_switch_freeze_state(FreezeState.ALL)

func _switch_freeze_state(state: FreezeState) -> void:
	if state != current_state:
		gameplay.sfx().play("tick")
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
		
		FreezeState.START_PLAYERONLY:
			_handle_freeze_state_set_start_playeronly()
			pass
		
		FreezeState.START_ENEMIESONLY:
			_handle_freeze_state_set_start_enemiesonly()
			pass
			
		FreezeState.START_ALL:
			_handle_freeze_state_set_start_all()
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
	game_timer = 2.0
	gameplay.timer_label().visible = false
	_freeze()
	end_level()

func _handle_freeze_state_set_enemiesonly() -> void:
	player._unfreeze()
	game_timer = enemiesonly_freeze_state_duration[gameplay.level_switcher().level_index]
	gameplay.timer_label().visible = true

func _handle_freeze_state_set_playeronly() -> void:
	_unfreeze()
	_regenerate_nav_mesh()
	game_timer = playeronly_freeze_state_duration[gameplay.level_switcher().level_index]
	gameplay.timer_label().visible = true
	
func _handle_freeze_state_set_start_playeronly() -> void:
	player._freeze()
	gameplay.timer_label().visible = false
	
	player.ice_cube = IceCube.new()
	player.add_child(player.ice_cube)
	player.ice_cube.scale = Vector2(0.1, 0.1)
	player.ice_cube.rotation = -player.rotation
	
	for enemy in active_enemies:
		if enemy and enemy.ice_cube:
			enemy.ice_cube._set_thawing(true)
	
	await get_tree().create_timer(2).timeout
	_switch_freeze_state(FreezeState.PLAYERONLY)

	
func _handle_freeze_state_set_start_enemiesonly() -> void:
	_freeze()
	gameplay.timer_label().visible = false
	
	if player.ice_cube:
		player.ice_cube._set_thawing(true)
	
	for enemy in active_enemies:
		if enemy and !enemy.ice_cube:
			enemy.ice_cube = IceCube.new()
			enemy.ice_cube.global_position = enemy.global_position
			enemy.ice_cube.scale = Vector2(0.1, 0.1)
	
	await get_tree().create_timer(2).timeout
	_switch_freeze_state(FreezeState.ENEMIESONLY)
	
func _handle_freeze_state_set_start_all() -> void:
	pass

func _regenerate_nav_mesh() -> void:
	await get_tree().process_frame
	var source_geometry = NavigationMeshSourceGeometryData2D.new()

	for obstacle: NavigationObstacle2D in active_obstacles:
		obstacle.add_to_group("navigation")
		source_geometry.add_projected_obstruction(global_vertices(obstacle), true)

	var nav_poly = nav_region.navigation_polygon
	NavigationServer2D.parse_source_geometry_data(nav_region.navigation_polygon, source_geometry, nav_region)
	NavigationServer2D.bake_from_source_geometry_data(nav_poly, source_geometry)
	nav_region.navigation_polygon = nav_poly

func _freeze() -> void:
	for enemy in active_enemies:
		if enemy:
			enemy._freeze()

func _unfreeze() -> void:
	for enemy in active_enemies:
		if enemy:
			enemy._unfreeze()
