extends CharacterBody2D

const START_SPEED: int = 500
const ACCEL: int = 50
var win_size: Vector2
var dir: Vector2
var speed: int
const MAX_Y = 0.6

func _ready():
	win_size= get_viewport_rect().size
	
func new_ball():
	position.x = win_size.x/2
	position.y = randi_range(200, win_size.y/2)
	speed = START_SPEED
	dir = random_direction()
	
	
	
func _physics_process(delta: float):
	var collision = move_and_collide(dir * speed * delta)
	var collider
	
	if collision:
		collider =  collision.get_collider()
		if collider == $"../Player" :
			speed += ACCEL
			dir = new_direction(collider)
		
		elif collider == $"../Cpu":
			speed += ACCEL
			dir = dir.bounce(collision.get_normal())
			
		else:
			dir = dir.bounce(collision.get_normal())
	
func random_direction():
	var new_dir: Vector2
	new_dir.x = [1,-1].pick_random()
	new_dir.y = randf_range(-1,1)
	return new_dir.normalized()
	
	
func new_direction(collider):
	var ball_y = position.y
	var pad_y = collider.position.y
	var dist = ball_y - pad_y
	var new_dir := Vector2()
	
#	flip x direction
	if dir.x > 0:
		new_dir.x = -1
	else:
		new_dir.x = 1
		
	new_dir.y = (dist/(collider.p_height/2)) * MAX_Y
	
	return new_dir.normalized()
	
	
	
	
	
	
