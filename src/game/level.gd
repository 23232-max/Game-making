extends Node2D

## Manages the game level/world
class_name Level

var tilemap: TileMap
var obstacles: Node2D
var interactables: Node2D

var school_areas: Dictionary = {}

func _ready() -> void:
	tilemap = get_node("TileMap")
	obstacles = get_node("Obstacles")
	interactables = get_node("Interactables")
	
	setup_school_areas()

func setup_school_areas() -> void:
	"""Initialize school locations"""
	school_areas = {
		"classroom_math": Vector2(300, 200),
		"classroom_english": Vector2(500, 200),
		"classroom_history": Vector2(700, 200),
		"classroom_science": Vector2(300, 400),
		"classroom_languages": Vector2(500, 400),
		"cafeteria": Vector2(700, 400),
		"hallway_main": Vector2(500, 300),
		"principal_office": Vector2(100, 100),
		"library": Vector2(800, 300)
	}

func get_area_position(area_name: String) -> Vector2:
	"""Get position of a school area"""
	if area_name in school_areas:
		return school_areas[area_name]
	return Vector2.ZERO

func is_valid_position(pos: Vector2) -> bool:
	"""Check if position is walkable"""
	# Check against tilemap collision
	var tile_pos = tilemap.local_to_map(pos)
	var tile_data = tilemap.get_cell_source_id(0, tile_pos)
	return tile_data != -1
