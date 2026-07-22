extends Control

## Head-up display
class_name HUD

var time_label: Label
var coins_label: Label
var inventory_label: Label
var task_label: Label
var suspicion_bar: ProgressBar

func _ready() -> void:
	time_label = Label.new()
	coins_label = Label.new()
	inventory_label = Label.new()
	task_label = Label.new()
	suspicion_bar = ProgressBar.new()
	
	# Add to scene
	add_child(time_label)
	add_child(coins_label)
	add_child(inventory_label)
	add_child(task_label)
	add_child(suspicion_bar)

func update_time(time_str: String) -> void:
	"""Update displayed time"""
	time_label.text = "Time: %s" % time_str

func update_coins(amount: int) -> void:
	"""Update coin display"""
	coins_label.text = "Coins: %d" % amount

func update_inventory(item_count: int, capacity: int) -> void:
	"""Update inventory display"""
	inventory_label.text = "Inventory: %d/%d" % [item_count, capacity]

func update_task(task: Task) -> void:
	"""Update current task display"""
	if task:
		task_label.text = "Task: %s" % task.description
	else:
		task_label.text = "No active task"

func update_suspicion(level: int, threshold: int) -> void:
	"""Update suspicion bar"""
	suspicion_bar.max_value = threshold
	suspicion_bar.value = level
