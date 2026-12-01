extends Node2D

func update_score(score: int) -> void:
	set_meta("score",get_meta("score") + score)
	
	
	
