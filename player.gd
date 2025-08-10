extends StaticBody2D

var win_height : int #this will hold the height of the window
var p_height : int # this will hold the hieght of the paddle
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	win_height = get_viewport_rect().size.y
	p_height = $ColorRect.get_size().y # the $ sign is used to reference a child of the node

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_up") :
		position.y -= get_parent().PADDLE_SPEED * delta
	elif Input.is_action_pressed("ui_down"):
		position.y += get_parent().PADDLE_SPEED * delta
		
	#limit paddle movement to the screen
	position.y = clamp(position.y, p_height/2, win_height - p_height/2)
