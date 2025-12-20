class_name InventoryView
extends Control

var inventory: Inventory

@export var item_view_scene: PackedScene

func add_item_box(item: InventoryItem) -> void:
	var item_view: InventoryItemView = item_view_scene.instantiate()
	$ItemsContainer.add_child(item_view)
	var rect: TextureRect = item_view.get_node("Background/TextureRect")
	rect.texture = item.sprite
	item_view.item = item
	item_view.inventory = inventory

func remove_item_box(item: InventoryItem) -> void:
	for child: InventoryItemView in $ItemsContainer.get_children():
		if child.item == item:
			child.queue_free()

func set_item_number(item: InventoryItem, number: int) -> void:
	for child: InventoryItemView in $ItemsContainer.get_children():
		if child.item == item:
			child.set_number(number)
