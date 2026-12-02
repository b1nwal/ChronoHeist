extends Node2D

@onready var selectors : Array[Node] = $LevelSelect.get_children()
@onready var player := $Player
@onready var level_indicator := $LevelIndicator
@onready var highscore := $Score
@onready var music = MainAudio.get_node("Music")



func _ready() -> void:
	if(music.get_node("Music").event_guid != "{e426a959-2284-4ea4-a0b7-165271132ef2}"):
		music.switch_lobby()
		music.play()
	level_indicator.hide()
	highscore.hide()
	

func _process(delta: float) -> void:
	level_indicator.hide()
	highscore.hide()
	for selector in selectors:
		check_collisions(selector)
	
func check_collisions(selector: Node) -> void:
	if player.global_position.distance_squared_to(selector.global_position) < 4086:
		level_indicator.text = "PRESS E TO ENTER " + selector.get_meta("name").to_upper()
		highscore.text = "HIGHSCORE:" + str(Data.get_node("LevelData").get_score(selector.get_meta("name")+"Data"))
		if Input.is_key_pressed(KEY_E):
			music.switch_level()
			music.release_intro()
			get_tree().change_scene_to_packed(selector.get_meta("scene"))
		level_indicator.show()
		highscore.show()

	
	
