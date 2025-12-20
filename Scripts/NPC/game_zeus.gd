class_name Zeus extends Node

@export_subgroup("Level Settings")

@export var player : Player

@export var active_enemies : Array[Zombie]

@export var initial_state : FreezeState

@export var all_freeze_state_duration : float

@export var playeronly_freeze_state_duration : float

@export var enemiesonly_freeze_state_duration : float

@export_subgroup("Internal")

@export var current_state : FreezeState

enum FreezeState {
	NONE,
	PLAYERONLY,
	ENEMIESONLY,
	ALL
}

func _ready() -> void:
	_switch_festive_state(initial_state)
	pass

func _switch_festive_state(state: FreezeState) -> void:
	current_state = state
	
	match state:
		FreezeState.ALL:
			_handle_festive_state_set_all()
			pass
			
		FreezeState.ENEMIESONLY:
			_handle_festive_state_set_enemiesonly()
			pass
			
		FreezeState.PLAYERONLY:
			_handle_festive_state_set_playeronly()
			pass
			
		_:
			pass

func _handle_festive_state_set_all() -> void:
	_freeze()
	_wait_freeze_state_elapsed(all_freeze_state_duration, FreezeState.PLAYERONLY)

func _handle_festive_state_set_enemiesonly() -> void:
	_unfreeze()
	player._freeze()
	_wait_freeze_state_elapsed(enemiesonly_freeze_state_duration, FreezeState.PLAYERONLY)

func _handle_festive_state_set_playeronly() -> void:
	_freeze()
	player._unfreeze()
	_wait_freeze_state_elapsed(playeronly_freeze_state_duration, FreezeState.ENEMIESONLY)
	
func _wait_freeze_state_elapsed(duration: float, next_freeze_state : FreezeState) -> void:
	await get_tree().create_timer(duration).timeout
	_switch_festive_state(next_freeze_state)

func _freeze() -> void:
	for enemy in active_enemies:
		if enemy:
			enemy._freeze()

func _unfreeze() -> void:
	for enemy in active_enemies:
		if enemy:
			enemy._unfreeze()
