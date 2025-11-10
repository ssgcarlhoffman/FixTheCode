extends CharacterBody2D

# Player movement constants
const SPEED = 300.0
const JUMP_VELOCITY = -500.0
const ACCELERATION = 1500.0
const FRICTION = 1200.0

# Get the gravity from the project settings
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# Player stats
var health = 3
var score = 0
var is_alive = true

# Animation state
var is_facing_right = true

@onready var animated_sprite = $AnimatedSprite2D
@onready var collision_shape = $CollisionShape2D

func _ready():
	# Initialize player
	add_to_group("player")

func _physics_process(delta):
	if not is_alive:
		return

	# Apply gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		play_animation("jump")

	# Get input direction
	var direction = Input.get_axis("move_left", "move_right")

	# Apply acceleration or friction
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION * delta)

		# Flip sprite based on direction
		if direction > 0 and not is_facing_right:
			is_facing_right = true
			animated_sprite.flip_h = false
		elif direction < 0 and is_facing_right:
			is_facing_right = false
			animated_sprite.flip_h = true

		# Play run animation if on floor
		if is_on_floor():
			play_animation("run")
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)

		# Play idle animation if on floor and not moving
		if is_on_floor() and abs(velocity.x) < 10:
			play_animation("idle")

	# Play fall animation if in air and moving down
	if not is_on_floor() and velocity.y > 0:
		play_animation("fall")

	move_and_slide()

	# Check if fell off the world
	if position.y > 1000:
		die()

func play_animation(anim_name):
	if animated_sprite.animation != anim_name:
		animated_sprite.play(anim_name)

func take_damage(amount = 1):
	if not is_alive:
		return

	health -= amount

	# Flash effect
	modulate = Color(1, 0.3, 0.3)
	await get_tree().create_timer(0.1).timeout
	modulate = Color(1, 1, 1)

	if health <= 0:
		die()

func collect_item(value):
	score += value
	# Emit signal or update UI
	get_tree().call_group("ui", "update_score", score)

func die():
	if not is_alive:
		return

	is_alive = false
	play_animation("idle")

	# Game over logic
	get_tree().call_group("ui", "show_game_over")

	# Restart after delay
	await get_tree().create_timer(2.0).timeout
	get_tree().reload_current_scene()

func respawn():
	health = 3
	is_alive = true
	score = 0
	position = Vector2(100, 0)
	velocity = Vector2.ZERO
