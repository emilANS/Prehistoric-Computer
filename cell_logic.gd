extends CharacterBody2D

var cell_info: Dictionary = {}

func _ready():
	
	cell_info["cell_character"] = self
	
	cell_info["is_cell_selected"] = false
	
	cell_info["has_flag"] = false
	
	cell_info["type_of_flag"] = "normal"
	
	cell_info["number_of_input"] = 1
	
	cell_info["is_connected_to"] = []
	
	cell_info["output_connections"] = []
	
	cell_info["is_this_cell_gate_between_input_and_output"] = false
	
	cell_info["input_connections"] = []
	
