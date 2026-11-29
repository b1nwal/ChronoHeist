extends CanvasLayer

@onready var node := $Node2D
@onready var dim := $Node2D/Dim
@onready var title := $Node2D/Title
@onready var background_splash := $Node2D/BackgroundSplash
@onready var time_taken := $Node2D/TimeTaken
@onready var artifacts_stolen := $Node2D/ArtifactsStolen
@onready var loops_done := $Node2D/LoopsDone
@onready var amount_earned := $Node2D/AmountEarned
@onready var score_label := $Node2D/Score
@onready var flash := $Flash

var label_num : int = 0
var tweens : Array[Tween]
var time : int
var art : int 
var loops : int
var earned : int 

var stat_displayed : bool = false
var stat_screen_displayed : bool = false
var any_input_pressed := false
var final_score := false
var waiting_for_input := false


func _ready():
	randomize()
	#pass_stats(1, 1, 1, 1)

func _physics_process(delta: float) -> void:
	if stat_screen_displayed:
		if any_input_pressed:
			if not stat_displayed:
				showstat(time, art, loops, earned)
			elif stat_displayed:
				#_stop(label_num)
				pass

func _stop(label_number : int):
	tweens[label_number].kill()
	if label_num < tweens.size() - 1:
		label_num += 1
	print(label_number)

func set_label_text(iterator : int, value : int, label : Label):
	if iterator >= 100:
		label.text = str(value).pad_zeros(5)
	else:
		var rand = randi_range(0, 99999)
		label.text = str(rand).pad_zeros(5)

func _animate_score(value : int, label : Label, length : int):
	var tween : Tween = create_tween()
	tween.tween_method(set_label_text.bind(value, label), 0, 100, length)
	tweens.append(tween)

func showstat(time, art, loops, earned):
	stat_displayed = true
	node.show()
	_animate_score(time, time_taken, 1)
	_animate_score(art, artifacts_stolen, 2)
	_animate_score(loops, loops_done, 3)
	_animate_score(earned, amount_earned, 4)
	await get_tree().create_timer(5).timeout
	_show_final_score()

func pass_stats(t, a, l, e):
	stat_screen_displayed = true
	time = t
	art = a
	loops = l
	earned = e

func _input(event: InputEvent) -> void:
	if event.is_pressed() and not event.is_echo():
		any_input_pressed = true
	elif event.is_released():
		any_input_pressed = false

func _show_final_score():
	flash.show()
	score_label.show()
	background_splash.modulate = Color(1, 1, 1, 1)
	create_tween().tween_property(flash, "color", Color(1, 1, 1, 0), 2)
	create_tween().tween_property(score_label, "position", Vector2(1568, 736), 2)
	create_tween().tween_property(score_label, "theme_override_font_sizes/font_size", 250, 2)
	
