extends Node

## Player inventory system
class_name Inventory

var items: Array[Item] = []
var coins: int = 0
var max_capacity: int = 10

signal inventory_changed
signal coins_changed(new_amount: int)
signal item_added(item: Item)
signal item_removed(item: Item)
signal capacity_full

func add_item(item: Item) -> bool:
	"""Add item to inventory"""
	if items.size() < max_capacity:
		items.append(item)
		inventory_changed.emit()
		item_added.emit(item)
		return true
	else:
		capacity_full.emit()
		return false

func remove_item(item: Item) -> bool:
	"""Remove item from inventory"""
	if item in items:
		items.erase(item)
		inventory_changed.emit()
		item_removed.emit(item)
		return true
	return false

func add_coins(amount: int) -> void:
	"""Add coins"""
	coins += amount
	coins_changed.emit(coins)

func remove_coins(amount: int) -> bool:
	"""Remove coins (for buying)"""
	if coins >= amount:
		coins -= amount
		coins_changed.emit(coins)
		return true
	return false

func is_full() -> bool:
	return items.size() >= max_capacity

func get_item_count() -> int:
	return items.size()

func has_item(item_id: String) -> bool:
	"""Check if inventory has specific item"""
	for item in items:
		if item.item_id == item_id:
			return true
	return false

func has_key_for_class(class_name: String) -> bool:
	"""Check if player has key for specific class"""
	for item in items:
		if item.item_type == "key" and class_name in item.class_name:
			return true
	return false

func get_cheat_sheets() -> Array[Item]:
	"""Get all cheat sheets in inventory"""
	var sheets: Array[Item] = []
	for item in items:
		if item.item_type == "cheat_sheet":
			sheets.append(item)
	return sheets

func clear_inventory() -> void:
	"""Clear all items"""
	items.clear()
	inventory_changed.emit()
