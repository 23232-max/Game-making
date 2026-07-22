extends Node

## Utility helper functions
class_name Helpers

## Calculate distance between two points
static func distance(point1: Vector2, point2: Vector2) -> float:
	return point1.distance_to(point2)

## Check if point is within range
static func is_in_range(point1: Vector2, point2: Vector2, range_distance: float) -> bool:
	return distance(point1, point2) <= range_distance

## Get random element from array
static func random_element(array: Array):
	if array.size() > 0:
		return array[randi() % array.size()]
	return null

## Clamp value between min and max
static func clamp_value(value: float, min_val: float, max_val: float) -> float:
	return maxf(minf(value, max_val), min_val)

## Format time from minutes
static func format_time(minutes: int) -> String:
	var hours = minutes / 60
	var mins = minutes % 60
	return "%02d:%02d" % [hours, mins]

## Get random position in area
static func random_position_in_area(center: Vector2, radius: float) -> Vector2:
	var angle = randf() * TAU
	var distance = randf() * radius
	return center + Vector2(cos(angle), sin(angle)) * distance
