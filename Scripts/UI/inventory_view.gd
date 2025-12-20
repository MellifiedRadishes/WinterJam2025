class_name InventoryView
extends Control

var inventory: Inventory

@onready var any_item_selected: bool = false
@onready var selected_item_index: int = 0
@onready var items_container: HBoxContainer = $ItemsContainer

@export var item_view_scene: PackedScene

func _process(_delta: float) -> void:
	var child_count: int = items_container.get_child_count()
	if child_count == 0:
		any_item_selected = false
	if Input.is_action_just_pressed("NextItem") and child_count > 0:
		any_item_selected = true
		selected_item_index = (selected_item_index + 1) % child_count
	if Input.is_action_just_pressed("PreviousItem") and child_count > 0:
		any_item_selected = true
		selected_item_index = (selected_item_index + 1) % child_count
	if (Input.is_action_just_pressed("Place")
		and any_item_selected
		and not inventory.player.placing_item):
			var child: InventoryItemView = items_container.get_child(selected_item_index)
			inventory.use_item(child.item)

func add_item_box(item: InventoryItem) -> void:
	var item_view: InventoryItemView = item_view_scene.instantiate()
	$ItemsContainer.add_child(item_view)
	var rect: TextureRect = item_view.get_node("Background/TextureRect")
	rect.texture = item.sprite
	item_view.item = item
	item_view.inventory = inventory
	item_view.inventory_view = self

func remove_item_box(item: InventoryItem) -> void:
	for child: InventoryItemView in $ItemsContainer.get_children():
		if child.item == item:
			child.queue_free()

func set_item_number(item: InventoryItem, number: int) -> void:
	for child: InventoryItemView in $ItemsContainer.get_children():
		if child.item == item:
			child.set_number(number)
