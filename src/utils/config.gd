extends Node

## Configuration management
class_name ConfigManager

var config_data: Dictionary = {}
var config_path: String = "user://game_config.json"

func _ready() -> void:
	load_config()

func load_config() -> void:
	"""Load configuration from file"""
	if ResourceLoader.exists(config_path):
		var file = FileAccess.open(config_path, FileAccess.READ)
		if file:
			var json_string = file.get_as_text()
			var json = JSON.new()
			json.parse(json_string)
			config_data = json.get_data()
	else:
		config_data = get_default_config()
		save_config()

func save_config() -> void:
	"""Save configuration to file"""
	var json_string = JSON.stringify(config_data)
	var file = FileAccess.open(config_path, FileAccess.WRITE)
	if file:
		file.store_string(json_string)

func get_config(key: String, default = null):
	"""Get config value"""
	return config_data.get(key, default)

func set_config(key: String, value) -> void:
	"""Set config value"""
	config_data[key] = value
	save_config()

func get_default_config() -> Dictionary:
	"""Get default configuration"""
	return {
		"game": {
			"title": "School Cheating Simulator",
			"version": "0.1.0",
			"difficulty": "normal"
		},
		"graphics": {
			"resolution": "1920x1080",
			"fullscreen": false,
			"vsync": true
		},
		"audio": {
			"master_volume": 0.8,
			"music_volume": 0.6,
			"sfx_volume": 0.8
		}
	}
