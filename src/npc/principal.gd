extends NPC

## Principal NPC
class_name Principal

func _ready() -> void:
	npc_type = "principal"
	detection_range = 200.0
	suspicion_threshold = 60  # Very strict
	super._ready()

func load_tasks() -> void:
	"""Load principal quests"""
	var quest1 = Task.new()
	quest1.task_id = "retrieve_item"
	quest1.description = "Retrieve an important item from outside school"
	quest1.task_type = "principal"
	quest1.difficulty = 4
	quest1.reward_coins = 100
	quest1.reward_answers = ["all_subjects"]
	available_tasks.append(quest1)

func is_available_at_time(current_time: int) -> bool:
	"""Principal available during office hours"""
	# Office hours: 9:00-3:30
	if current_time >= 540 and current_time <= 930:
		return true
	return false

func execute_task_reward(player: Player, task: Task) -> void:
	super.execute_task_reward(player, task)
	
	# Principal gives significant rewards
	if task.difficulty >= 4:
		player.add_coins(100)
