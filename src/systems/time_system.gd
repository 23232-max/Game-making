extends Node

## Time management system
class_name TimeSystem

var current_time: int = 480  # Start at 8:00 AM (minutes since midnight)
var current_day: int = 1
var time_scale: float = 1.0  # Speed up/slow down time

# Time constants
const TIME_MORNING = 480      # 8:00 AM
const TIME_LUNCH = 720        # 12:00 PM
const TIME_AFTERNOON = 960    # 4:00 PM
const TIME_END = 1440         # 11:59 PM

signal time_changed(new_time: int)
signal day_changed(new_day: int)
signal time_period_changed(period: String)
signal time_reached(target_time: int)

func update(delta: float) -> void:
	"""Update time (called from _process)"""
	var old_time = current_time
	advance_time(delta * time_scale)
	
	if old_time != current_time:
		time_changed.emit(current_time)

func advance_time(minutes: float) -> void:
	"""Advance time by given minutes"""
	current_time += int(minutes)
	
	if current_time >= TIME_END:
		end_day()

func get_current_time() -> String:
	"""Get formatted time string (HH:MM)"""
	var hours = current_time / 60
	var minutes = current_time % 60
	return "%02d:%02d" % [hours, minutes]

func get_time_period() -> String:
	"""Get current time period"""
	if current_time < TIME_LUNCH:
		return "morning"
	elif current_time < TIME_AFTERNOON:
		return "lunch"
	else:
		return "afternoon"

func is_time_for(event_time: int) -> bool:
	"""Check if current time matches or passes event time"""
	return current_time >= event_time

func end_day() -> void:
	"""End current day and start next"""
	current_time = 0
	current_day += 1
	day_changed.emit(current_day)

func set_time(new_time: int) -> void:
	"""Set time directly (for testing/debug)"""
	current_time = clampi(new_time, 0, TIME_END)
	time_changed.emit(current_time)

func pause_time() -> void:
	"""Pause time progression"""
	time_scale = 0.0

func resume_time() -> void:
	"""Resume time progression"""
	time_scale = 1.0
