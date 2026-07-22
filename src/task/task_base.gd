extends Node

## Base task/quest class
class_name Task

var task_id: String = ""
var description: String = ""
var task_type: String = ""  # "teacher", "staff", "principal"
var difficulty: int = 1  # 1-5
var reward_coins: int = 0
var reward_keys: int = 0
var reward_answers: Array[String] = []
var completion_status: bool = false
var time_limit: int = -1  # -1 = no limit, otherwise minutes
var created_at: int = 0

signal task_completed
signal task_failed

func is_completed() -> bool:
	return completion_status

func mark_complete() -> void:
	completion_status = true
	task_completed.emit()

func mark_failed() -> void:
	task_completed.emit()  # Still emit for cleanup
	task_failed.emit()

func get_reward() -> Dictionary:
	return {
		"coins": reward_coins,
		"keys": reward_keys,
		"answers": reward_answers
	}

func is_time_expired(current_time: int) -> bool:
	if time_limit == -1:
		return false
	return (current_time - created_at) > time_limit
