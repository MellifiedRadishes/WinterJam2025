class_name Zombie extends CharacterBody2D

@export_subgroup("Attributes")

@export var health : float = 100.0

@export var damage : float = 20.0

@export var move_speed : float = 100.0

@export_subgroup("Internal")

@export var max_collisions : int = 5

@export var ice_cube: IceCube

@export_subgroup("Target")

@onready var nav_agent : NavigationAgent2D = $NavigationAgent2D

@onready var gameplay : Gameplay = get_node("/root/Gameplay")

var has_target : bool = false

var active : bool = true

func _ready() -> void:
	_freeze()
	gameplay.zeus().active_enemies.append(self)

func _physics_process(delta: float) -> void:
	if active:
		var player: Player = gameplay.zeus().player
		if player.gift_bag:
			nav_agent.target_position = player.gift_bag.global_position
		else:
			nav_agent.target_position = player.global_position

		var next_path_pos := nav_agent.get_next_path_position()
		var direction := global_position.direction_to(next_path_pos)

		look_at(next_path_pos)

		velocity = direction * move_speed * delta
		var collision_count = 0
		var collision = move_and_collide(velocity)

		while collision and collision_count < max_collisions:
			var collider = collision.get_collider()
			if collider is Player or collider is WoodenBarricade:
				collider._damage(damage)
				break
			else:
				collision_count += 1

func _process(_delta: float) -> void:
	if health <= 0.0:
		gameplay.zeus().active_enemies.erase(self)
		queue_free()

func _freeze() -> void:
	active = false

func _unfreeze() -> void:
	active = true
