extends Node2D

@onready var options_menu: Control = get_node("../OptionsMenu")
@onready var draw_cell_node: Node2D = get_node("../DrawCellNode")
@onready var connection_cell_node: Node2D = get_node("../ConnectionCellNode")
@onready var flag_logic: Node2D = get_node("../FlagLogic")

func _input(event: InputEvent):
	
	if event.is_action_pressed("select"):
		draw_cell_node.create_cell(get_local_mouse_position(), $"../Cells")

var main_cell: CharacterBody2D

var second_cell: CharacterBody2D

func _on_click_cell(viewport, event, shape_idx, cell_character: CharacterBody2D):
	
	if event is InputEventMouseButton and event.pressed:
		
		if event.button_index == MOUSE_BUTTON_RIGHT:

			options_menu.show_options_menu(get_local_mouse_position())
			
			main_cell = cell_character
			
func _connect_cell(viewport, event, shape_idx, cell_character: CharacterBody2D):
	if event is InputEventMouseButton and event.pressed:
		if Input.is_key_pressed(KEY_CTRL):
			
			second_cell = cell_character
			
			connection_cell_node.create_connection(main_cell, second_cell)
	

func _on_give_normal_flag_button_pressed():
	
	flag_logic.create_flag(main_cell, "normal")
	


func _on_give_and_flag_button_pressed() -> void:
	
	flag_logic.create_flag(main_cell, "and")
	


func _on_give_xor_flag_button_pressed() -> void:
	
	flag_logic.create_flag(main_cell, "xor")
	


func _on_give_xnor_flag_button_pressed() -> void:
	
	flag_logic.create_flag(main_cell, "xnor")
	


func _on_give_nand_flag_button_pressed() -> void:
	
	flag_logic.create_flag(main_cell, "nand")
	

@onready var pause_continue_button: Button = get_node("../UI/pause_continue")

var pause_continue_pressed: int = 0

func _on_pause_continue_pressed() -> void:
	
	if pause_continue_pressed == 0:
		
		flag_logic.is_paused = true
		pause_continue_button.text = "Continue"
		pause_continue_pressed += 1
		
	else:
		
		flag_logic.is_paused = false
		pause_continue_button.text = "Pause"
		pause_continue_pressed -= 1
		


@onready var accelerate_time_button: Button = get_node("../UI/accelerate_time")

var accelerate_time_pressed = 0

func _on_accelerate_time_pressed() -> void:
	
	if accelerate_time_pressed == 0:
		
		accelerate_time_button.text = "Decelerate Time"
		
		flag_logic.is_time_accelerated = true
		
		accelerate_time_pressed += 1
	
	else:
		
		accelerate_time_button.text = "Accelerate Time"
		
		flag_logic.is_time_accelerated = false
		
		accelerate_time_pressed -= 1
	


func _on_remove_flag_button_pressed() -> void:
	
	flag_logic.remove_flag(main_cell)
	


func _on_reset_all_flags_pressed() -> void:
	
	flag_logic.remove_all_flags()
	
