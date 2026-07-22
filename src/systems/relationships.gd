extends Node

## NPC relationship system
class_name RelationshipSystem

var relationships: Dictionary = {}  # NPC ID -> relationship level (-100 to 100)

signal relationship_changed(npc_id: String, new_level: int)
signal friendship_unlocked(npc_id: String)
signal trust_broken(npc_id: String)

func set_relationship(npc_id: String, level: int) -> void:
	"""Set relationship level with NPC"""
	var clamped_level = clampi(level, -100, 100)
	relationships[npc_id] = clamped_level
	relationship_changed.emit(npc_id, clamped_level)
	
	# Check for friendship unlock
	if clamped_level >= 50 and (npc_id not in relationships or relationships[npc_id] < 50):
		friendship_unlocked.emit(npc_id)
	
	# Check for trust broken
	if clamped_level <= -50 and (npc_id not in relationships or relationships[npc_id] > -50):
		trust_broken.emit(npc_id)

func add_relationship(npc_id: String, amount: int) -> void:
	"""Modify relationship"""
	var current = relationships.get(npc_id, 0)
	set_relationship(npc_id, current + amount)

func get_relationship(npc_id: String) -> int:
	"""Get relationship level with NPC"""
	return relationships.get(npc_id, 0)

func is_friendly(npc_id: String) -> bool:
	"""Check if NPC is friendly"""
	return relationships.get(npc_id, 0) >= 50

func is_hostile(npc_id: String) -> bool:
	"""Check if NPC is hostile"""
	return relationships.get(npc_id, 0) <= -50
