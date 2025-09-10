extends Node2D

@onready var control_cell_node: Node2D = get_node("../ControlCellNode")

func create_cell_sprite(sprite: String, scale_sprite: Vector2):
	
	var cell_sprite: Sprite2D = Sprite2D.new()
	
	cell_sprite.texture = load(sprite)
	
	cell_sprite.scale = scale_sprite
	
	return cell_sprite

func create_cell_collision(position: Vector2):
	
	var cell_collision: CollisionShape2D = CollisionShape2D.new()
	
	var cell_collision_circle: CircleShape2D = CircleShape2D.new()
	
	cell_collision.shape = cell_collision_circle
	
	cell_collision.scale.x = 2.5
	
	cell_collision.scale.y = 6.0
	
	cell_collision.position.x -= 5
	
	cell_collision.position.y -= 17
	
	return cell_collision
	

func create_cell_area2D(cell_position: Vector2, cell_character: CharacterBody2D):
	
	var cell_area2d: Area2D = Area2D.new()
	
	cell_area2d.add_child(create_cell_collision(cell_position))
	
	cell_area2d.connect("input_event", Callable(control_cell_node, "_on_click_cell").bind(cell_character))
	
	cell_area2d.connect("input_event", Callable(control_cell_node, "_connect_cell").bind(cell_character))
	
	return cell_area2d

func create_cell(position_of_cell: Vector2, node_to_add: Node2D):
	
	var cell_character: CharacterBody2D = CharacterBody2D.new()
	
	cell_character.position = position_of_cell
	
	cell_character.add_child(create_cell_sprite("res://character.png", Vector2(1.0, 1.0)))
	
	cell_character.add_child(create_cell_area2D(position_of_cell, cell_character))
	
	var cell_script = preload("res://cell_logic.gd")
	
	cell_character.set_script(cell_script)
	
	node_to_add.add_child(cell_character)
