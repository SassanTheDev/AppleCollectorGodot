extends Area2D
var speed = 10

func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("UP"):
		if(position.y >speed + 25):
			position += speed * Vector2(0, -1).normalized()
	if Input.is_action_pressed("DOWN"):
		if(position.y < 1080 - speed - 25):
			position += speed * Vector2(0, 1).normalized()
	if Input.is_action_pressed("RIGHT"):
		if(position.x < 1920 - speed - 25):
			position += speed * Vector2(1, 0).normalized()
	if Input.is_action_pressed("LEFT"):
		if(position.x > speed + 25):
			position += speed * Vector2(-1, 0).normalized()
