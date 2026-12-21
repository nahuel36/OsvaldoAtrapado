class_name Osvaldo extends CharacterBody2D

@export var SPEED:float = 150.0
@export var JUMP_VELOCITY:float = -400.0
@export var FALL_VELOCITY_MULTIPLIER:float = 1

var ignore_move:bool
var ignore_gravity:bool

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var jumpvelact;
var fallmultact;

func _ready()-> void:
	fallmultact = FALL_VELOCITY_MULTIPLIER
	jumpvelact = JUMP_VELOCITY
	ignore_move = false

func do_ignore_move()->void:
	ignore_move = true
	animated_sprite_2d.play("idle")

func do_ignore_gravity()->void:
	ignore_gravity = true
	
func _physics_process(delta: float) -> void:
	if(ignore_move):return
	
	# Add the gravity.
	if not is_on_floor() && not ignore_gravity:
		velocity += get_gravity() * delta * FALL_VELOCITY_MULTIPLIER

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)


	# Flips the sprite
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true

	# Play animations
	if is_on_floor():
		if direction == 0:
			animated_sprite_2d.play("idle")
		else:	
			animated_sprite_2d.play("move")
	else:
		animated_sprite_2d.play("jump")

	move_and_slide()
