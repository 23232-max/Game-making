extends Node

## Detection and consequence system
class_name Detection

var detected_players: Array = []

signal player_detected(player: Player, npc: NPC)
signal detection_triggered

func check_player_visibility(player: Player, npc_group: Node) -> void:
	"""Check if any NPC can see the player"""
	for npc in npc_group.get_children():
		if npc is NPC:
			if is_player_visible(player, npc):
				trigger_detection(player, npc)

func is_player_visible(player: Node2D, npc: NPC) -> bool:
	"""Check if NPC can see player (distance + line of sight)"""
	var distance = npc.global_position.distance_to(player.global_position)
	
	# Check distance
	if distance >= npc.detection_range:
		return false
	
	# Check line of sight (ray casting)
	var space_state = player.get_world_2d().direct_space_state
	var query = PhysicsRayQueryParameters2D.create(npc.global_position, player.global_position)
	var result = space_state.intersect_ray(query)
	
	# If no collision or collision is the player, they're visible
	if result == null or result.collider == player:
		return true
	
	return false

func trigger_detection(player: Player, npc: NPC) -> void:
	"""Handle player detection"""
	if player not in detected_players:
		detected_players.append(player)
		player_detected.emit(player, npc)
		detection_triggered.emit()
		
		# Get player caught
		player.get_caught()
		print("Player caught by %s!" % npc.npc_name)

func clear_detection(player: Player) -> void:
	"""Clear detection for player"""
	if player in detected_players:
		detected_players.erase(player)
