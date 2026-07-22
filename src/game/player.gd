extends CharacterBody2D

## Main player character
class_name Player

var inventory: Inventory
var current_task: Task
var suspicion_level: int = 0
var detention_count: int = 0
var coins: int = 0

@export var speed: float = 200.0
@export var detection_range: float = 300.0

signal coins_changed(new_amount: int)
signal detention_increased(count: int)
signal task_updated(task: Task)

func _ready() -> void:
	inventory = Inventory.new()

func _process(delta: float) -> void:
	handle_input()
	move_and_slide()

func handle_input() -> void:
	var input_dir = Vector2.ZERO
	input_dir.x = Input.get_axis("ui_left", "ui_right")
	input_dir.y = Input.get_axis("ui_up", "ui_down")
	velocity = input_dir.normalized() * speed

func interact_with_npc(npc: NPC) -> void:
	"""Initiate interaction with an NPC"""
	if npc:
		npc.interact_with_player(self)

func take_item(item: Item) -> bool:
	"""Add item to inventory"""
	return inventory.add_item(item)

func complete_task(task: Task) -> void:
	"""Complete a task and receive rewards"""
	if task:
		current_task = null
		task.mark_complete()
		
		# Apply rewards
		var reward = task.get_reward()
		add_coins(reward["coins"])
		
		# Add answers to inventory
		for answer in reward["answers"]:
			var item = Item.new()
			item.item_id = answer
			item.item_type = "answer"
			take_item(item)
		
		task_updated.emit(null)

func add_coins(amount: int) -> void:
	"""Add coins to player balance"""
	coins += amount
	coins_changed.emit(coins)

func get_caught() -> void:
	"""Handle player being caught"""
	detention_count += 1
	detention_increased.emit(detention_count)
	suspicion_level = 0
	
	# Confiscate some items
	if inventory.items.size() > 0:
		inventory.remove_item(inventory.items[0])
	
	# Teleport to detention area (classroom or office)
	global_position = Vector2(100, 100)

func get_suspicion_level() -> int:
	return suspicion_level

func increase_suspicion(amount: int = 10) -> void:
	suspicion_level += amount
