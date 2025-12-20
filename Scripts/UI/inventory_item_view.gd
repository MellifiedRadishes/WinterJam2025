class_name InventoryItemView
extends Node

var inventory: Inventory
var item: InventoryItem

@onready var mouse_on: bool = false

func _mouse_enter() -> void:
	mouse_on = true

func _mouse_exit() -> void:
	mouse_on = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouse:
		var mouse_event: InputEventMouse = event
		if mouse_event.is_pressed() and mouse_on:
			inventory.use_item(item)

func set_number(number: int) -> void:
	var number_label: Label = $Background/NumberLabel
	number_label.text = "%d" % number
