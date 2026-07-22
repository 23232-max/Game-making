extends Node

## Base item class
class_name Item

var item_id: String = ""
var item_name: String = ""
var item_type: String = ""  # "cheat_sheet", "key", "tool", "answer"
var description: String = ""
var class_name: String = ""  # For keys and cheat sheets
var weight: int = 1
var value: int = 0  # Resale value

func _init(p_id: String = "", p_name: String = "", p_type: String = "") -> void:
	item_id = p_id
	item_name = p_name
	item_type = p_type
