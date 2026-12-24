class_name SwirlPortalAtract extends SwirlPortal

@export var player:Osvaldo
@export var force:float
@export var adjustx:float
@export var force2:float
@export var power_exp:float
@export var other_swirl_portals: Array[SwirlPortalAtract]

var timer:float
var tick:float
var is_in_center: bool
var movingVector: Vector2
var start_pressed: bool
var stop_pressed: bool
var is_inside:bool

func _ready() -> void:
	timer = 0
	tick = 0
	is_in_center = false	
	is_inside = false	
	stop_pressed = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	timer += delta
	if(stop_pressed):
		player.scale.x = lerpf(player.scale.x,1,delta*4)			
		player.scale.y = lerpf(player.scale.y,1,delta*4)
		player.ignore_move = true
		#player.velocity.y = 0
		if(timer < 0.4):
			player.velocity = 500 * movingVector		
		if(timer > 0.25):
			effect_amount = lerpf(effect_amount,1,delta*4)
		if(timer > 0.4):
			player.velocity.x = lerpf(player.velocity.x,0,delta*20)
			player.velocity.y = lerpf(player.velocity.y,0,delta*20)					
		if(timer > 0.5):
			player.ignore_move = false
			player.ignore_gravity = false
			stop_pressed = false
			is_in_center = false
			start_pressed = false
			var node = get_node("Osvaldo")
			if(node!=null):node.reparent(get_parent())
		#print("Timer: ", timer, " | Progress: ", progress, " | Velocity: ", player.velocity.x)
		player.rotation_degrees = 0
		player.move_and_slide()
		return
	
	if(is_in_center):
		player.rotate(delta*4)
		var verticalDir = Input.get_axis("move_down","jump")
		var horizontalDir := Input.get_axis("move_left", "move_right")
		if(start_pressed):
			if(timer > 1):
				stop_pressed = true
				timer = 0
				movingVector = Vector2(horizontalDir, -verticalDir)
				player.do_ignore_gravity()	
			else:
				player.scale.x = lerpf(player.scale.x, 0.15,delta)			
				player.scale.y = lerpf(player.scale.y, 0.15,delta)
				effect_amount = lerpf(effect_amount,0,delta*4)
		else: 
				if(horizontalDir != 0 || verticalDir != 0):
					player.animated_sprite_2d.sprite_frames.set_animation_loop("jump",false)
					player.animated_sprite_2d.sprite_frames.set_animation_speed("jump",3.8)
					player.animated_sprite_2d.play("jump")
					start_pressed = true
					timer = 0
		return
	if(timer < 0.5): return
	tick += delta
	if(tick < 0.04): return

	if(is_inside && global_position.distance_squared_to(player.global_position)>400):
		var distance = global_position.distance_to(player.global_position)
		player.velocity += pow(distance,power_exp)* (global_position-player.global_position).normalized() *adjustx*(force)*(tick)*(force2)
		#player.scale = Vector2(1,1) * pow(distance,1)/(adjustx)
		player.rotation_degrees = 0
		is_in_center = false
		player.move_and_slide()
	else:
		if(is_inside):
			player.velocity = Vector2.ZERO
	if(global_position.distance_squared_to(player.global_position)<400):
		player.do_ignore_move()
		is_in_center = true
		start_pressed = false	
	tick -= 0.04


func _on_area_2d_area_entered(body: Node2D) -> void:
	if(other_swirl_portals != null):
		for portal in other_swirl_portals:
			portal.stop_pressed = false
			portal.is_in_center = false
			portal.start_pressed = false		
	is_inside = true # Replace with function body.
	player.do_ignore_gravity()
	player.do_ignore_move()
	player.velocity = Vector2.ZERO
	body.call_deferred("reparent",self)
		
func _on_area_2d_area_exited(body: Node2D) -> void:
	is_inside = false # Replace with function body.
