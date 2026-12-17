extends Marker2D

@export var player:CharacterBody2D
@export var force:float
@export var adjustx:float
@export var force2:float
@export var power_exp:float
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(position.distance_to(player.position)>20):
		player.velocity.x += pow(position.x-player.position.x,power_exp)*adjustx*(force)*(delta)*(force2)
	else:
		player.velocity = Vector2(0,0)
