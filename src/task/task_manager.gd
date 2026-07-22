extends Node

## Manages all tasks in the game
class_name TaskManager

var active_tasks: Array[Task] = []
var completed_tasks: Array[Task] = []
var available_tasks: Array[Task] = []

signal task_activated(task: Task)
signal task_completed(task: Task)
signal task_failed(task: Task)

func add_available_task(task: Task) -> void:
	"""Add task to available pool"""
	available_tasks.append(task)

func activate_task(task: Task) -> void:
	"""Start a task"""
	if task not in active_tasks:
		active_tasks.append(task)
		task_activated.emit(task)

func complete_task(task: Task) -> void:
	"""Mark task as completed"""
	if task in active_tasks:
		active_tasks.erase(task)
		completed_tasks.append(task)
		task.mark_complete()
		task_completed.emit(task)

func fail_task(task: Task) -> void:
	"""Mark task as failed"""
	if task in active_tasks:
		active_tasks.erase(task)
		task.mark_failed()
		task_failed.emit(task)

func get_active_tasks() -> Array[Task]:
	return active_tasks

func get_completed_tasks() -> Array[Task]:
	return completed_tasks

func get_available_tasks() -> Array[Task]:
	return available_tasks

func get_tasks_by_type(task_type: String) -> Array[Task]:
	var tasks: Array[Task] = []
	for task in active_tasks:
		if task.task_type == task_type:
			tasks.append(task)
	return tasks
