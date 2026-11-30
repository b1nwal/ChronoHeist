extends Sprite2D

func _ready():
	_start_float()

# make the artifact move up and down
func _start_float() -> void:
	var t := create_tween().set_loops()
	t.tween_property(self, "position", Vector2(0, -100), 1.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	t.tween_property(self, "position", Vector2(0, -112), 1.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
