extends Node2D

@onready var control: Node2D = get_node("../ControlCellNode")
@onready var draw_cell_node: Node2D = get_node("../DrawCellNode")

@onready var cells_node: Node2D = get_node("../Cells")

var is_input_connection_button_pressed: bool = false
var is_output_connection_button_pressed: bool = false

var connections_are_set: bool = false

func _on_connect_button_pressed():
	
	if is_output_connection_button_pressed:
		
		is_output_connection_button_pressed = false
	
	is_input_connection_button_pressed = true

func _on_output_connection_button_pressed() -> void:
	
	if is_input_connection_button_pressed:
		
		is_input_connection_button_pressed = false
	
	is_output_connection_button_pressed = true
	

func _process(delta: float):
	
	if is_input_connection_button_pressed or is_output_connection_button_pressed or connections_are_set:
		
		queue_redraw()

func draw_connection_decoration(color: Color):
	
	draw_line(control.main_cell.position, get_local_mouse_position(), color)
	
	draw_circle(get_local_mouse_position(), 30.0, color, false)
	

func _draw():
	
	if is_input_connection_button_pressed:
		
		draw_connection_decoration(Color.WHITE)

	if is_output_connection_button_pressed:
		
		draw_connection_decoration(Color.LIME_GREEN)
	
	for cell in cells_node.get_children():
		
		var cell_info = cell.cell_info
		
		var connections_of_cell = cell_info.is_connected_to
		
		var cell_character = cell_info.cell_character
		
		if len(connections_of_cell) > 0:
			
			for connected_cell in connections_of_cell:
				
				draw_line(connected_cell.position, cell_character.position, Color.WHITE)
			
	

func create_connection(main_cell: CharacterBody2D, selected_cell: CharacterBody2D):
	
	if main_cell:
	
		if is_input_connection_button_pressed:
	
			main_cell.cell_info.input_connections.append(selected_cell)
			
			# Spooky code !
			selected_cell.cell_info.input_connections.append(main_cell)
		
		if is_output_connection_button_pressed:
			
			main_cell.cell_info.output_connections.append(selected_cell)
			
			selected_cell.cell_info.output_connections.append(main_cell)
		
		main_cell.cell_info.is_connected_to.append(selected_cell)
		selected_cell.cell_info.is_connected_to.append(main_cell)
		
