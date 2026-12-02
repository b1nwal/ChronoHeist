extends Node

@onready var music = $Music

func switch_level():
	music.event_guid = "{3ace9a90-760a-46a8-945a-efeb9447ac4b}" 
	
func switch_lobby():
	music.event_guid = "{e426a959-2284-4ea4-a0b7-165271132ef2}" 
	
func play():
	music.play()
	
func stop():
	music.stop()
	
func hold_intro():
	music.set_parameter("in_intro", "true")

func release_intro():
	music.set_parameter("in_intro", "false")
