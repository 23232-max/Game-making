extends Control

## Main menu and pause menu
class_name Menus

var main_menu_container: VBoxContainer
var pause_menu_container: VBoxContainer
var game_over_menu_container: VBoxContainer

func _ready() -> void:
	# Create main menu
	main_menu_container = VBoxContainer.new()
	add_child(main_menu_container)
	
	# Create pause menu
	pause_menu_container = VBoxContainer.new()
	add_child(pause_menu_container)
	
	# Create game over menu
	game_over_menu_container = VBoxContainer.new()
	add_child(game_over_menu_container)

func show_main_menu() -> void:
	"""Show main menu"""
	main_menu_container.visible = true
	pause_menu_container.visible = false
	game_over_menu_container.visible = false

func show_pause_menu() -> void:
	"""Show pause menu"""
	main_menu_container.visible = false
	pause_menu_container.visible = true
	game_over_menu_container.visible = false

func show_game_over_menu(won: bool) -> void:
	"""Show game over menu"""
	main_menu_container.visible = false
	pause_menu_container.visible = false
	game_over_menu_container.visible = true
