extends Control

var hide_option_clicks_count: int = 0

func show_options_menu(position_of_option: Vector2):
	
	self.position = Vector2(position_of_option.x + 30, position_of_option.y)
	
	self.show()
	

func _input(event: InputEvent):
	
	if event.is_action_pressed("options"):
		hide_option_clicks_count += 1
	
	
	if hide_option_clicks_count == 2:
		hide_options_menu()
		
		hide_option_clicks_count = 0

func hide_options_menu():
	
	self.hide()

func _ready():
	
	self.hide()
