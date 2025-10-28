extends Area2D
signal player_entered_food
var random_generator = RandomNumberGenerator.new()
func setPosition():
	var x_pos = random_generator.randi_range(150,1750)
	var y_pos = random_generator.randi_range(40,1040)
	position = Vector2(x_pos, y_pos)

func _ready() -> void:
	setPosition()

func onArea2DEntered(area: Area2D) -> void:
	if(area.name == "Player"):
		emit_signal("player_entered_food")
		setPosition()
