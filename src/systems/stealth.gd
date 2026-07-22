extends Node

## Stealth mechanics system
class_name StealthSystem

var is_crouching: bool = false
var crouch_speed_multiplier: float = 0.5
var noise_level: float = 0.0

signal stealth_state_changed(is_crouching: bool)
signal noise_detected(level: float)

func set_crouch(should_crouch: bool) -> void:
	"""Set player crouch state"""
	if is_crouching != should_crouch:
		is_crouching = should_crouch
		stealth_state_changed.emit(is_crouching)

func get_speed_multiplier() -> float:
	"""Get speed multiplier based on stealth state"""
	if is_crouching:
		return crouch_speed_multiplier
	return 1.0

func add_noise(amount: float) -> void:
	"""Add noise from player actions"""
	noise_level = mini(noise_level + amount, 100.0)
	noise_detected.emit(noise_level)

func decay_noise(delta: float) -> void:
	"""Noise decays over time"""
	noise_level = maxf(noise_level - (delta * 10), 0.0)

func is_sneaky() -> bool:
	"""Check if player is being stealthy"""
	return is_crouching and noise_level < 30.0
