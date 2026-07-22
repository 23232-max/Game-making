extends NPC

## Teacher NPC
class_name Teacher

var subject: String = ""
var classroom_position: Vector2

func _ready() -> void:
	npc_type = "teacher"
	detection_range = 250.0
	suspicion_threshold = 80
	super._ready()

func load_tasks() -> void:
	"""Load teacher tasks"""
	# Create simple teacher tasks
	var task1 = Task.new()
	task1.task_id = "pick_up_trash_%s" % subject
	task1.description = "Pick up trash in %s classroom" % subject
	task1.task_type = "teacher"
	task1.difficulty = 1
	task1.reward_coins = 5
	task1.reward_answers = [subject]
	available_tasks.append(task1)

func is_available_at_time(current_time: int) -> bool:
	"""Teachers available during class times and office hours"""
	# Morning: 8:00-12:00
	# Afternoon: 1:00-3:30
	if current_time >= 480 and current_time <= 720:
		return true
	if current_time >= 780 and current_time <= 930:
		return true
	return false
