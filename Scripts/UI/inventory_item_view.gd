class_name InventoryItemView
extends Node

var inventory: Inventory
var inventory_view: InventoryView
var item: InventoryItem

@export var not_selected_color: Color
@export var selected_color: Color

@onready var mouse_on: bool = false

@onready var background: ColorRect = $Background

func _mouse_enter() -> void:
	mouse_on = true

func _mouse_exit() -> void:
	mouse_on = false

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Place") and mouse_on:
		inventory.use_item(item)
	var container = inventory_view.items_container
	var sel_index = inventory_view.selected_item_index
	var is_selected = (container.get_child(sel_index) == self
		and inventory_view.any_item_selected)
	background.color = selected_color if is_selected else not_selected_color

func set_number(number: int) -> void:
	var number_label: Label = $Background/NumberLabel
	number_label.text = "%d" % number
