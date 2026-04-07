extends Node

var ip = Vector2(0,832-32*3)
var speed = 250.0
var vehicle_scene = preload("res://obstacles/vehicle/vehicle.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for i in range(5):
		_start_road(Vector2(ip.x if i%2==0 else 1270 ,ip.y-64*i),1 if i%2==0 else -1)
		await get_tree().create_timer(randf_range(1.0,2.0)).timeout

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass
	
func _start_road(spwanPosition,direction):
	for i in range(4):
		var vehicle = vehicle_scene.instantiate() 
		vehicle.linear_velocity = Vector2(speed,0) if direction == 1 else Vector2(-speed,0)
		add_child(vehicle)
		vehicle.start(spwanPosition,direction)
		await get_tree().create_timer(randf_range(1.0,3.0)).timeout
	
