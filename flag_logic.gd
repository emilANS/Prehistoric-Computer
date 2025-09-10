extends Node2D

@onready var cells_node: Node2D = get_node("../Cells")

var input_number: int = 1

var is_paused: bool = false

var is_time_accelerated: bool = false

func reset_input_number():
	
	input_number = 1
	
	get_node("../OptionsMenu/ButtonsInterface/NumberInput").value = 1
	

func create_sprite_for_flag():
	
	var flag_sprite: Sprite2D = Sprite2D.new()
	
	flag_sprite.texture = preload("res://flag.png")
	
	flag_sprite.scale = Vector2(0.7, 0.7)
	
	flag_sprite.position.x += 30.0
	flag_sprite.position.y -= 30.0
	
	flag_sprite.name = "flag"
	
	return flag_sprite
	

func wait(time: float):
	
	if is_time_accelerated == false:
	
		await get_tree().create_timer(time).timeout
	

func create_flag(cell_to_add_flag: CharacterBody2D, type_of_flag: String):
	
	await wait(0.5)
	
	var flag_sprite: Sprite2D = create_sprite_for_flag()
	
	cell_to_add_flag.cell_info.has_flag = true
	
	cell_to_add_flag.cell_info.type_of_flag = type_of_flag
	
	cell_to_add_flag.cell_info.number_of_input = input_number
	
	cell_to_add_flag.add_child(flag_sprite)
	
	reset_input_number()
	

func remove_flag_sprite(cell: CharacterBody2D):
	
	var sprite_flag: Sprite2D = cell.get_node("flag")
	
	if sprite_flag:
		sprite_flag.queue_free()
	

func remove_flag(cell: CharacterBody2D):
	
	cell.cell_info.has_flag = false
	
	cell.cell_info.type_of_flag = "normal"
	
	cell.cell_info.number_of_input = 1
	
	print(cell.cell_info)
	
	remove_flag_sprite(cell)
	

func remove_all_flags():
	
	for cell: CharacterBody2D in get_node("../Cells").get_children():
			
			remove_flag(cell)

func pass_corrent(connected: CharacterBody2D):
	
	if connected.cell_info.has_flag == false:
		
		create_flag(connected, "normal")
		

func pass_entire_array_corrent(cell: CharacterBody2D):
	
	for connected in cell.cell_info.is_connected_to:
		
		if connected.cell_info.has_flag == false:
			
			create_flag(connected, "normal")
			
		

func check_if_cell_gate_is_between_input_and_output(cell: CharacterBody2D):
	
	if cell.cell_info.is_this_cell_gate_between_input_and_output == false:
		
		return true
		
	

func check_normal_flag_input_connections(cell: CharacterBody2D):
	
	if check_if_cell_gate_is_between_input_and_output(cell) == false:
	
		for connection in cell.cell_info.input_connections:
			
				pass_corrent(connection)

func check_normal_flag_output_connections(cell: CharacterBody2D):
	
	for connection in cell.cell_info.output_connections:
		
		connection.cell_info.is_this_cell_gate_between_input_and_output = true
		
		pass_corrent(connection)

func check_and_flag_connections_input(cell: CharacterBody2D):
	
	var number_of_connections: int = 0
	
	var number_of_connected_flags: int = 0
	
	for connected in cell.cell_info.input_connections:
	
		number_of_connections += 1
	
		if connected.cell_info.has_flag:
			number_of_connected_flags += 1
		
		if number_of_connected_flags == cell.cell_info.number_of_input:
			
			for outputs in cell.cell_info.output_connections:
			
				pass_corrent(outputs)
	

func check_xor_flag_connections(cell: CharacterBody2D):
	
	var number_of_true: int = 0
	
	for connection in cell.cell_info.input_connections:
		
		if connection.cell_info.has_flag:
			number_of_true += 1
	
	if number_of_true % 2 == 1:
		
		for outputs in cell.cell_info.output_connections:
		
			pass_corrent(outputs)
	

func check_xnor_flag_connections(cell: CharacterBody2D):
	
	var number_of_true: int = 0
	
	for connection in cell.cell_info.input_connections:
		
		if connection.cell_info.has_flag:
			number_of_true += 1
	
	if number_of_true % 2 == 0:
		
		for outputs in cell.cell_info.output_connections:
		
			pass_corrent(outputs)

func check_nand_flag_connections(cell: CharacterBody2D):
	
	var number_of_true: int = 0
	var number_of_false: int = 0
	
	for connection in cell.cell_info.input_connections:
		
		if connection.cell_info.has_flag:
			number_of_true += 1
		else:
			number_of_false += 1
	
	if number_of_false > 0:
		
		for outputs in cell.cell_info.output_connections:
			
			pass_corrent(outputs)
		
	

func handling_for_loop_cells():
	
	for cell in cells_node.get_children():
	
		var cell_info = cell.cell_info
		
		if len(cell_info.is_connected_to) > 0:
			
			for connection in cell_info.is_connected_to:
				
				if cell_info.has_flag:
					
					if connection in cell.cell_info.input_connections:
						
						if cell_info.type_of_flag == "normal":
							check_normal_flag_input_connections(cell)
						
						if cell_info.type_of_flag == "and":
							check_and_flag_connections_input(cell)
						
						if cell_info.type_of_flag == "xor":
							check_xor_flag_connections(cell)
						
						if cell_info.type_of_flag == "xnor":
							check_xnor_flag_connections(cell)
						
						if cell_info.type_of_flag == "nand":
							
							check_nand_flag_connections(cell)
						
					if connection in cell.cell_info.output_connections:
						
						if cell_info.type_of_flag == "normal":
							check_normal_flag_output_connections(cell)
				

func _process(delta: float):
	
	if is_paused == false:
		handling_for_loop_cells()


func _on_change_of_number_input(value: int) -> void:
	
	input_number = value
