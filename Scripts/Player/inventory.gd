class_name Inventory
extends Node

@onready var items: Dictionary = {}
@onready var gameplay: Gameplay = $/root/Gameplay
@onready var player: Player = get_parent()

var view: InventoryView
@export var view_scene: PackedScene

@export var debug_item: InventoryItem

func _ready() -> void:
	view = view_scene.instantiate()
	gameplay.ui_layer().add_child.call_deferred(view)
	view.inventory = self

func add_item(item: InventoryItem) -> void:
	var count = items.get_or_add(item, 0)
	items.set(item, count + 1)
	if count == 0:
		view.add_item_box(item)
	view.set_item_number(item, count + 1)

func use_item(item: InventoryItem) -> void:
	var count = items.get_or_add(item, 0)
	if count <= 0:
		return
	if player.placing_item:
		return
	items.set(item, count - 1)
	view.set_item_number(item, count - 1)
	if count == 1:
		view.remove_item_box(item)
		items.erase(item)
	var item_node = item.place_scene.instantiate()
	gameplay.sfx().play("hold")
	player.arms.add_child(item_node)
	player.placing_item = item_node
	print("Used item %s" % item.name)

func clear() -> void:
	items.clear()
	view.visible = false
