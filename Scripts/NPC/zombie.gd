class_name Zombie extends CharacterBody2D

@export var move_speed : float = 100.0

@export var player : Player

@onready var nav_agent : NavigationAgent2D = $NavigationAgent2D

var has_target : bool = false

var active : bool = true

func _physics_process(_delta: float) -> void:
	if active:
		nav_agent.target_position = player.global_position
		var next_path_pos := nav_agent.get_next_path_position()
		var direction := global_position.direction_to(next_path_pos)
		
		look_at(next_path_pos)
		
		velocity = direction * move_speed
		move_and_slide()
	pass

func _freeze() -> void:
	active = false
	
func _unfreeze() -> void:
	active = true
