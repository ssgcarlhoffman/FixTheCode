extends Camera2D

# Camera smoothing
@export var smoothing_speed = 5.0
@export var look_ahead_distance = 100.0

var player: CharacterBody2D = null

func _ready():
	# Find the player
	await get_tree().process_frame
	player = get_tree().get_first_node_in_group("player")

func _process(_delta):
	if player:
		# Get player position
		var target_position = player.global_position

		# Add look-ahead based on player direction
		if player.velocity.x > 0:
			target_position.x += look_ahead_distance
		elif player.velocity.x < 0:
			target_position.x -= look_ahead_distance

		# Smooth camera movement
		global_position = global_position.lerp(target_position, smoothing_speed * _delta)
