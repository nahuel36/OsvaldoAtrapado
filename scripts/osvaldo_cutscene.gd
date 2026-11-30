extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _ready()-> void:
	animated_sprite_2d.sprite_frames.set_animation_loop("move", true)
	animated_sprite_2d.sprite_frames.set_animation_speed("move",15)
	animated_sprite_2d.sprite_frames.set_animation_loop("idle", true)

func move_to_right() -> void:
	animated_sprite_2d.play("move")

func stop_move() -> void:
	animated_sprite_2d.play("idle")
		
