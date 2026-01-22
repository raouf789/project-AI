extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -400.0

@onready var wall_ray: RayCast2D = $wall
@onready var ground_ray: RayCast2D = $ground
@onready var Animated_Sprite=$AnimatedSprite2D

var dir := 1

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	velocity.x = dir * SPEED

	move_and_slide()
	
	if wall_ray.is_colliding() or not ground_ray.is_colliding():
		turn_around()

	# animation simple
		Animated_Sprite.flip_h = dir < 0

func turn_around() -> void:
	dir *= -1
	# Mettre les raycasts du bon côté (devant l'ennemi)
	wall_ray.target_position.x = abs(wall_ray.target_position.x) * dir
	ground_ray.position.x = abs(ground_ray.position.x) * dir
			 
