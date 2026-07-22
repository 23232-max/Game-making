extends Control

## Dialogue system for NPC interactions
class_name DialogueSystem

var dialogue_box: PanelContainer
var dialogue_text: Label
var speaker_name: Label
var current_dialogue: Array[String] = []
var dialogue_index: int = 0

func _ready() -> void:
	dialogue_box = PanelContainer.new()
	dialogue_text = Label.new()
	speaker_name = Label.new()
	
	dialogue_box.add_child(speaker_name)
	dialogue_box.add_child(dialogue_text)
	add_child(dialogue_box)
	
	dialogue_box.visible = false

func show_dialogue(npc_name: String, lines: Array[String]) -> void:
	"""Display dialogue from NPC"""
	speaker_name.text = npc_name
	current_dialogue = lines
	dialogue_index = 0
	dialogue_box.visible = true
	
	show_next_line()

func show_next_line() -> void:
	"""Show next line of dialogue"""
	if dialogue_index < current_dialogue.size():
		dialogue_text.text = current_dialogue[dialogue_index]
		dialogue_index += 1
	else:
		hide_dialogue()

func hide_dialogue() -> void:
	"""Hide dialogue box"""
	dialogue_box.visible = false
	dialogue_index = 0
