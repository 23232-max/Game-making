extends CharacterBody2D

## Base NPC class
class_name NPC

var npc_name: String
var npc_type: String  # "teacher", "staff", "principal"
var available_tasks: Array[Task] = []
var schedule: Dictionary = {}  # Time-based schedule
var detection_range: float = 300.0
var suspicion_threshold: int = 100
var relationship: int = 0  # With player (-100 to 100)
var current_task_offer: Task

var is_available: bool = true
var is_suspicious: bool = false

signal task_offered(task: Task)
signal player_detected
signal interaction_complete

func _ready() -> void:
	load_tasks()

func offer_task() -> Task:
	"""Offer a random available task to player"""
	if available_tasks.size() > 0:
		current_task_offer = available_tasks[randi() % available_tasks.size()]
		task_offered.emit(current_task_offer)
		return current_task_offer
	return null

func detect_player(player: Node2D) -> bool:
	"""Check if player is within detection range"""
	var distance = global_position.distance_to(player.global_position)
	if distance < detection_range:
		# TODO: Add line-of-sight check
		player_detected.emit()
		return true
	return false

func execute_task_reward(player: Player, task: Task) -> void:
	"""Give player rewards for task completion"""
	var reward = task.get_reward()
	player.add_coins(reward["coins"])
	
	# Increase relationship
	relationship = mini(relationship + 10, 100)

func interact_with_player(player: Player) -> void:
	"""Handle interaction with player"""
	print("%s is interacting with player" % npc_name)
	
	# Offer task
	var task = offer_task()
	if task:
		print("Task offered: %s" % task.description)

func is_available_at_time(current_time: int) -> bool:
	"""Check if NPC is available at current time"""
	# Default: always available
	return is_available

func load_tasks() -> void:
	"""Load tasks from data file"""
	# TODO: Load from JSON
	pass

func set_suspicion(level: int) -> void:
	"""Set how suspicious NPC is of player"""
	if level >= suspicion_threshold:
		is_suspicious = true
