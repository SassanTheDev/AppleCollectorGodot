extends Control

var s_log_packed = preload("res://Source/Items/Log/Log.tscn")
var score = 0
func spawnLog():
	var s_log = s_log_packed.instantiate()
	add_child(s_log)
	s_log.connect("player_entered_log", Callable(self, "onPlayerHitLog"))

func onTimerTimeout() -> void:
		spawnLog()

func onPlayerHitLog():
	score = 0
	get_node("score/l_score").text = str(score)


func onPlayerEnteredFood() -> void:
	score += 1
	get_node("score/l_score").text = str(score)
