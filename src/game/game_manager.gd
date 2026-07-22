extends Node

## Main game controller - orchestrates all systems
class_name GameManager

var player: Player
var task_manager: TaskManager
var time_system: TimeSystem
var detection_system: Detection
var inventory: Inventory
var npc_manager: Node

var game_paused: bool = false
var game_state: String = "playing"  # playing, paused, game_over, won

signal game_state_changed(new_state: String)
signal player_caught
signal task_completed(task: Task)
signal time_changed(new_time: int)

func _ready() -> void:
	# Initialize all systems
	player = get_parent().get_node("Player")
	task_manager = TaskManager.new()
	time_system = TimeSystem.new()
	detection_system = Detection.new()
	inventory = Inventory.new()
	npc_manager = get_parent().get_node("NPCs")
	
	# Connect signals
	detection_system.player_detected.connect(_on_player_detected)
	time_system.day_changed.connect(_on_day_changed)
	time_system.time_changed.connect(_on_time_changed)

func _process(delta: float) -> void:
	if game_paused:
		return
	
	# Main game loop
	time_system.update(delta)
	detection_system.check_player_visibility(player, npc_manager)
	update_ui()

func pause_game() -> void:
	game_paused = true
	get_tree().paused = true
	game_state = "paused"
	game_state_changed.emit(game_state)

func resume_game() -> void:
	game_paused = false
	get_tree().paused = false
	game_state = "playing"
	game_state_changed.emit(game_state)

func end_game(won: bool) -> void:
	game_state = "game_over" if not won else "won"
	game_state_changed.emit(game_state)

func save_game() -> void:
	var save_data = {
		"player_position": player.global_position,
		"coins": player.coins,
		"detention_count": player.detention_count,
		"inventory": inventory.items,
		"completed_tasks": task_manager.completed_tasks,
		"time": time_system.current_time,
		"day": time_system.current_day
	}
	var json_string = JSON.stringify(save_data)
	var file = FileAccess.open("user://save_game.json", FileAccess.WRITE)
	if file:
		file.store_string(json_string)

func load_game() -> void:
	var file = FileAccess.open("user://save_game.json", FileAccess.READ)
	if file:
		var json_string = file.get_as_text()
		var json = JSON.new()
		json.parse(json_string)
		var save_data = json.get_data()
		
		if save_data:
			player.global_position = Vector2(save_data["player_position"][0], save_data["player_position"][1])
			player.coins = save_data["coins"]
			player.detention_count = save_data["detention_count"]
			time_system.current_time = save_data["time"]
			time_system.current_day = save_data["day"]

func _on_player_detected() -> void:
	player_caught.emit()

func _on_time_changed(new_time: int) -> void:
	time_changed.emit(new_time)

func _on_day_changed() -> void:
	print("Day changed to: ", time_system.current_day)

func update_ui() -> void:
	# Update HUD with current game state
	pass
