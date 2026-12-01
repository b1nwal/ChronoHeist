extends Node2D

@export var variants: Array[Texture2D]

@onready var sprite = $Sprite2D
@onready var point_label = $Label

func update_unlock(is_unlocked, min, max):
	if is_unlocked:
		sprite.texture = variants[0]
		point_label.text = "OPEN"
	else:
		sprite.texture = variants[1]
		point_label.text = str(min) + "/" + str(max)
	
