class_name Inventory
extends Node

@onready var items: Dictionary = {}
@onready var gameplay: Gameplay = $/root/Gameplay

var view: InventoryView
@export var view_scene: PackedScene

@export var debug_item: InventoryItem

func _ready() -> void:
	view = view_scene.instantiate()
	gameplay.ui_layer().add_child.call_deferred(view)
	view.inventory = self

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		add_item(debug_item)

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
	items.set(item, count - 1)
	view.set_item_number(item, count - 1)
	if count == 1:
		view.remove_item_box(item)
		items.erase(item)
	print("Used item %s" % item.name)
