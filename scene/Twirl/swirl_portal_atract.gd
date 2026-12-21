extends Marker2D

@export var player:Osvaldo
@export var force:float
@export var adjustx:float
@export var force2:float
@export var power_exp:float

var timer:float
var tick:float
var is_inside: bool
var movingVector: Vector2
var start_pressed: bool
var stop_pressed: bool
func _ready() -> void:
	timer = 0
	tick = 0
	is_inside = false		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	timer += delta
	if(stop_pressed):
		player.ignore_move = true
		#player.velocity.y = 0
		if(timer < 1):
			var progress = clampf(timer / 1,0,1)
			player.velocity = ease(progress,-5) * 200 * movingVector			
		if(timer > 1):
			player.velocity.x = lerpf(player.velocity.x,0,delta*2)
			player.velocity.y = lerpf(player.velocity.y,0,delta*2)			
		#print("Timer: ", timer, " | Progress: ", progress, " | Velocity: ", player.velocity.x)
		player.rotation_degrees = 0
		player.move_and_slide()
		return
	
	if(is_inside):
		player.rotate(delta*4) 
		var verticalDir = Input.get_axis("move_down","jump")
		var horizontalDir := Input.get_axis("move_left", "move_right")
		if(start_pressed):
			if(horizontalDir == 0 && verticalDir == 0):		
				stop_pressed = true
				timer = 0
		if(horizontalDir != 0 || verticalDir != 0):
			start_pressed = true
			movingVector = Vector2(horizontalDir, -verticalDir)
			player.do_ignore_gravity()
		return
	if(timer < 0.5): return
	tick += delta
	if(tick < 0.04): return

	if(position.distance_squared_to(player.position)>400):
		var distance = position.distance_to(player.position)
		player.velocity += pow(distance,power_exp)* (position-player.position).normalized() *adjustx*(force)*(tick)*(force2)
		#player.scale = Vector2(1,1) * pow(distance,1)/(adjustx)
		player.rotation_degrees = 0
		is_inside = false
	else:
		player.velocity = Vector2(0,0)
	if(position.distance_squared_to(player.position)<400):
		player.do_ignore_move()
		is_inside = true
		start_pressed = false	
	tick -= 0.04
