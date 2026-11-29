extends Camera2D

@export var player: CharacterBody2D
var screen_size = Vector2(640, 360) # Your exact target resolution

func _ready():
	# Instantly teleport to the correct room before the screen renders
	if player:
		var grid_x = floor(player.global_position.x / screen_size.x)
		var grid_y = floor(player.global_position.y / screen_size.y)
		var target_x = (grid_x * screen_size.x) + (screen_size.x / 2.0)
		var target_y = (grid_y * screen_size.y) + (screen_size.y / 2.0)
		global_position = Vector2(target_x, target_y)
		
		# The missing kill-switch for the first-frame pan
		reset_smoothing()
		
func _physics_process(_delta):
	if player:
		# Divide player position by screen size and round down to find the grid cell
		var grid_x = floor(player.global_position.x / screen_size.x)
		var grid_y = floor(player.global_position.y / screen_size.y)
		
		# Calculate the exact center of that grid cell
		var target_x = (grid_x * screen_size.x) + (screen_size.x / 2.0)
		var target_y = (grid_y * screen_size.y) + (screen_size.y / 2.0)
		
		# Update the camera's position. Smoothing handles the glide automatically.
		global_position = Vector2(target_x, target_y)
