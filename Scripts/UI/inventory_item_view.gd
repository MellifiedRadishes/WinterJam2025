class_name InventoryItemView
extends Node

var inventory: Inventory
var item: InventoryItem

func _input(event: InputEvent) -> void:
	if event is InputEventMouse:
		var mouse_event: InputEventMouse = event
		if mouse_event.is_pressed():
			inventory.use_item(item)

func set_number(number: int) -> void:
	var number_label: Label = $Background/NumberLabel
	number_label.text = "%d" % number
