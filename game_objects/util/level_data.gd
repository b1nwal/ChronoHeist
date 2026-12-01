extends Node2D

func update_score(name: String, score: int, replay: Array) -> void:
	var level_data = get_node(name)

	var highscore = level_data.get_meta("highscore")
	if score > highscore:
		level_data.set_meta("highscore", score)
		level_data.set_meta("highscore_replay", replay)
	
func get_score(name: String) -> int:
	var level_data = get_node(name)
	var highscore = level_data.get_meta("highscore")
	return highscore
