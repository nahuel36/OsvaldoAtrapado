extends Path2D

@export var pingpong: bool
@export var objectToMove:Node2D
var actualProg
@onready var path_follow_2d: PathFollow2D = $PathFollow2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	actualProg = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	actualProg += delta 
	if(pingpong):
		path_follow_2d.progress_ratio = pingpong(actualProg,1) 
	else:
		path_follow_2d.progress_ratio = actualProg
		if(actualProg > 1):
			actualProg = 0
	objectToMove.position = path_follow_2d.position
