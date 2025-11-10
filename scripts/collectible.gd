extends Area2D

# Collectible properties
@export var value = 10
@export var collectible_type = "coin"

@onready var animated_sprite = $AnimatedSprite2D
@onready var collision_shape = $CollisionShape2D

func _ready():
	add_to_group("collectibles")

	# Connect the body_entered signal
	body_entered.connect(_on_body_entered)

	# Play animation
	if animated_sprite and animated_sprite.sprite_frames.has_animation(collectible_type):
		animated_sprite.play(collectible_type)

func _on_body_entered(body):
	if body.is_in_group("player"):
		collect(body)

func collect(player):
	# Give points to player
	player.collect_item(value)

	# Play collection effect
	animated_sprite.visible = false
	collision_shape.disabled = true

	# Optional: play sound effect here
	# $CollectSound.play()

	# Remove after a brief moment
	await get_tree().create_timer(0.1).timeout
	queue_free()
