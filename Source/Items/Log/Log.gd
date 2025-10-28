extends Area2D
signal player_entered_log
var direction
var speed 
var rng = RandomNumberGenerator.new()
func onAreaEntered(area: Area2D) -> void:
	if(area.name == "Player"):
		emit_signal("player_entered_log")

func setDirection():
	var random_direction = rng.randi_range(0, 1)
	if(random_direction == 0):
		direction = "left"
	else:
		direction = "right"

func setSpeed():
	speed = rng.randf_range(5, 20)
func setPosition():
	setDirection()
	setSpeed()
	if(direction == "left"):
		position.x = 0
		position.y = rng.randi_range(0, 1080)
	elif(direction == "right"):
		position.x = 1920
		position.y = rng.randi_range(0, 1080)

func _ready() -> void:
	setPosition()
func _physics_process(delta: float) -> void:
	if(direction == "left"):
		if(position.x == 1920):
			queue_free()
		else:
			position.x += speed
	elif(direction == "right"):
		if(position.x == 0):
			queue_free()
		else:
			position.x -= speed
