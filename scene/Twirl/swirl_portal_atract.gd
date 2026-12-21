extends Marker2D

@export var player:Osvaldo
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
	if(timer < 0.5): return
	tick += delta
	if(tick < 0.04): return

	if(position.distance_squared_to(player.position)>400):
		var distance = position.distance_to(player.position)
		player.velocity += pow(distance,power_exp)* (position-player.position).normalized() *adjustx*(force)*(tick)*(force2)
		#player.scale = Vector2(1,1) * pow(distance,1)/(adjustx)
		player.rotation_degrees = 0
	else:
		player.velocity = Vector2(0,0)
	if(position.distance_squared_to(player.position)<400):
		player.do_ignore_move()
		player.rotate(tick*4) 
	tick -= 0.04
