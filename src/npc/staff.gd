extends NPC

## Cafeteria and Cleaning Staff NPC
class_name Staff

var staff_role: String = ""  # "cafeteria" or "cleaning"
var work_area: String = ""

func _ready() -> void:
	npc_type = "staff"
	detection_range = 350.0
	suspicion_threshold = 90
	super._ready()

func load_tasks() -> void:
	"""Load staff tasks"""
	var task1 = Task.new()
	task1.task_id = "clean_cafeteria"
	task1.description = "Clean the cafeteria during break"
	task1.task_type = "staff"
	task1.difficulty = 3
	task1.reward_coins = 20
	task1.reward_keys = 1  # Get a key
	available_tasks.append(task1)

func is_available_at_time(current_time: int) -> bool:
	"""Staff available during meal times and after school"""
	# Lunch time: 12:00-1:00
	if current_time >= 720 and current_time <= 780:
		return true
	# After school: 3:30+
	if current_time >= 930:
		return true
	return false

func execute_task_reward(player: Player, task: Task) -> void:
	super.execute_task_reward(player, task)
	
	# Staff also give keys
	if task.reward_keys > 0:
		var key_item = Item.new()
		key_item.item_id = "key_access"
		key_item.item_type = "key"
		player.take_item(key_item)
