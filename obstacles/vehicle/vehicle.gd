extends RigidBody2D



var direction 
var force = 1
var inital_pos
var screen_size
var _types = ["bus","move1","move2","move3"]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	screen_size = get_viewport_rect().size
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if global_position.x > screen_size.x and direction == 1:
		global_position = inital_pos
	elif global_position.x < 0 and direction == -1:
		global_position = inital_pos



func start(pos,dir)->void:
	global_position = pos
	inital_pos = pos
	direction = dir
	if (direction == 1):
		$AnimatedSprite2D.flip_h = true
	else:
		$AnimatedSprite2D.flip_h = false
	$AnimatedSprite2D.play(_types[randi() % _types.size()])
	if $AnimatedSprite2D.animation == "bus":
		$carShape.disabled=true
		$busShape.disabled=false
	else:
		$carShape.disabled=false
		$busShape.disabled=true
	show()
	
	pass
