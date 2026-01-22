extends CharacterBody2D

const SPEED = 100.0
const JUMP_VELOCITY = -270.0

var is_attacking := false
@onready var Animated_Sprite = $joueur
@onready var orc = $enemie

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("move_left", "move_right")

	# Flip
	if direction > 0:
		Animated_Sprite.flip_h = false
	elif direction < 0:
		Animated_Sprite.flip_h = true

	# Attack: une seule fois à l'appui
	if Input.is_action_just_pressed("Attack_1") and is_on_floor() and not is_attacking:
		is_attacking = true
		Animated_Sprite.play("ATTACK_1")
		orc.play("degat")
	if Input.is_action_just_pressed("ATTACK_2") and is_on_floor() and not is_attacking:
		is_attacking = true
		Animated_Sprite.play("degat")
		orc.play("frape")
	if Input.is_action_just_pressed("ATTACK_3") and is_on_floor() and not is_attacking:
		is_attacking = true
		Animated_Sprite.play("ATTACK_3")
	# Animations quand on n'attaque pas
	if not is_attacking:
		if not is_on_floor():
			Animated_Sprite.play("jump")
		else:
			if direction == 0:
				Animated_Sprite.play("IDLE")
				orc.play("IDLE")
			else:
				Animated_Sprite.play("RUN")

	# Movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func _on_animated_sprite_2d_animation_finished() -> void:
	if Animated_Sprite.animation == "ATTACK_1" or Animated_Sprite.animation == "ATTACK_2" or Animated_Sprite.animation == "ATTACK_3" or Animated_Sprite.animation == "degat" :
		is_attacking = false
