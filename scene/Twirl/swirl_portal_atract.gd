extends Marker2D

@export var player:CharacterBody2D
@export var force:float
@export var adjustx:float
@export var force2:float
@export var power_exp:float

var timer:float
var tick:float

func _ready() -> void:
	timer = 0
	tick = 0
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	timer += delta
	if(timer > 0.5 && position.distance_squared_to(player.position)>400):
		tick += delta
		if(tick >= 0.04):
			player.velocity += pow(position.distance_to(player.position),power_exp)* (position-player.position).normalized() *adjustx*(force)*(tick)*(force2)
			tick -= 0.04
	else:
		player.velocity = Vector2(0,0)
