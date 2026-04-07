extends Area2D

signal  hit

var direction = Vector2(0.0,1.0)
var initial_pos
var new_dir	
var screen_size
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	hanlde_input()
	position = position.clamp(Vector2(0+32,0+32), Vector2(screen_size.x-32,screen_size.y-32))
	
func hanlde_input():
	if Input.is_action_just_pressed("move_up"):
		$AnimatedSprite2D.play("move")
		position.y -= 64.0
		new_dir = Vector2(0.0,1.0)
		if direction.angle_to(new_dir) != 0:
			$AnimatedSprite2D.rotate( direction.angle_to(new_dir))
			direction = new_dir
		
	if Input.is_action_just_pressed("move_right"):
		$AnimatedSprite2D.play("move")
		position.x += 64.0
		new_dir = Vector2(-1.0,0.0)
		if direction.angle_to(new_dir) != 0:
			$AnimatedSprite2D.rotate( direction.angle_to(new_dir))
			direction = new_dir
	if Input.is_action_just_pressed("move_left"):
		$AnimatedSprite2D.play("move")
		position.x -= 64.0
		new_dir = Vector2(1.0,0.0)
		if direction.angle_to(new_dir) != 0:
			$AnimatedSprite2D.rotate( direction.angle_to(new_dir))
			direction = new_dir
	if Input.is_action_just_pressed("move_down"):
		$AnimatedSprite2D.play("move")
		position.y += 64.0
		new_dir = Vector2(0.0,-1.0)
		if direction.angle_to(new_dir) != 0:
			$AnimatedSprite2D.rotate( direction.angle_to(new_dir))
			direction = new_dir
		
	
func start(pos):
	await get_tree().create_timer(2.0).timeout
	position = pos
	initial_pos = pos
	show()
	$CollisionShape2D.disabled = false
	$AnimatedSprite2D.play("idle")
	


func _on_animated_sprite_2d_animation_finished() -> void:
	$AnimatedSprite2D.play("idle")
	pass # Replace with function body.



func _on_body_entered(body: Node2D) -> void:
	print("Faddfa3w")
	hide()
	start(initial_pos)
	pass # Replace with function body.
