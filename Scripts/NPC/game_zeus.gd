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

@onready var failed: bool = false

var game_timer: float

@onready var gameplay: Gameplay = get_node("/root/Gameplay")

enum FreezeState {
	NONE,
	PLAYERONLY,
	ENEMIESONLY,
	ALL
}

func _ready() -> void:
	start_level()

func _process(delta: float) -> void:
	game_timer -= delta
	var mins: float = floor(game_timer / 60)
	gameplay.timer_label().text = "%02d:%02d" % [mins, game_timer - 60 * mins]
	if game_timer <= 0:
		match current_state:
			FreezeState.PLAYERONLY:
				_switch_freeze_state(FreezeState.ENEMIESONLY)
				pass

			FreezeState.ENEMIESONLY:
				_switch_freeze_state(FreezeState.ALL)
				pass

			FreezeState.ALL:
				if failed:
					gameplay.level_switcher().restart()
				else:
					gameplay.level_switcher().proceed()
				pass

			_:
				pass

func start_level() -> void:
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

func _handle_freeze_state_set_enemiesonly() -> void:
	_unfreeze()
	player._freeze()
	game_timer = enemiesonly_freeze_state_duration
	gameplay.timer_label().visible = true

func _handle_freeze_state_set_playeronly() -> void:
	_freeze()
	player._unfreeze()
	game_timer = playeronly_freeze_state_duration
	gameplay.timer_label().visible = true

func _freeze() -> void:
	for enemy in active_enemies:
		if enemy:
			enemy._freeze()

func _unfreeze() -> void:
	for enemy in active_enemies:
		if enemy:
			enemy._unfreeze()
