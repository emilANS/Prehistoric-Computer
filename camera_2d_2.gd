extends Camera2D

var normal_speed: int = 20

@onready var options_menu: Control = get_node("../OptionsMenu")

@onready var ui_menu: Control = get_node("../MainCamera/UI")

func zoom_up_menu():
	
	if options_menu.scale - Vector2(0.1, 0.1) >= Vector2(0.2, 0.2):
	
		options_menu.scale -= Vector2(0.1,0.1)
		
		ui_menu.scale -= Vector2(0.1, 0.1)

func zoom_down_menu():
	
	if options_menu.scale + Vector2(0.1, 0.1) <= Vector2(1.5, 1.5):
	
		options_menu.scale += Vector2(0.1, 0.1)
		
		ui_menu.scale += Vector2(0.1, 0.1)

func _input(event: InputEvent):
	
	if event.is_action("up"):
		
		self.position.y -= normal_speed
	
	if event.is_action("down"):
		
		self.position.y += normal_speed
	
	if event.is_action("left"):
		
		self.position.x -= normal_speed
	
	if event.is_action("right"):
		
		self.position.x += normal_speed
	
	if event.is_action("move_camera_fast"):
		
		normal_speed = 100
	
	if event.is_action("wheel_up"):
		
		zoom_up_menu()
		
		self.zoom += Vector2(0.2, 0.2)
	
	if event.is_action("wheel_down"):
		
		print(options_menu.scale)
		
		zoom_down_menu()
		
		self.zoom -= Vector2(0.2, 0.2)
	
