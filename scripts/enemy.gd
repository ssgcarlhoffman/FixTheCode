extends CharacterBody2D

# Enemy properties
const SPEED = 80.0
const PATROL_DISTANCE = 200.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var direction = -1
var start_position = Vector2.ZERO
var health = 2

@onready var animated_sprite = $AnimatedSprite2D
@onready var ray_cast_right = $RayCastRight
@onready var ray_cast_left = $RayCastLeft

func _ready():
	start_position = global_position
	add_to_group("enemies")

func _physics_process(delta):
	# Apply gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Move in current direction
	velocity.x = direction * SPEED

	# Check if hit a wall or edge
	if direction == -1:
		if ray_cast_left.is_colliding() or not is_on_floor():
			direction = 1
			animated_sprite.flip_h = true
	else:
		if ray_cast_right.is_colliding() or not is_on_floor():
			direction = -1
			animated_sprite.flip_h = false

	# Check patrol distance
	var distance_traveled = abs(global_position.x - start_position.x)
	if distance_traveled > PATROL_DISTANCE:
		direction *= -1
		animated_sprite.flip_h = not animated_sprite.flip_h

	# Play walk animation
	if animated_sprite.sprite_frames != null and animated_sprite.sprite_frames.has_animation("walk"):
		animated_sprite.play("walk")

	move_and_slide()

func take_damage(amount = 1):
	health -= amount

	# Flash effect
	modulate = Color(1, 0.5, 0.5)
	await get_tree().create_timer(0.1).timeout
	modulate = Color(1, 1, 1)

	if health <= 0:
		die()

func die():
	queue_free()

func _on_hitbox_body_entered(body):
	if body.is_in_group("player"):
		body.take_damage(1)
