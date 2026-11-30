extends CanvasLayer

@onready var node := $Node2D
@onready var dim := $Dim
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
#state and stage into the sequence
var stat_displayed : bool = false
var stat_screen_displayed : bool = false
var any_input_pressed := false
var final_score := false
var waiting_for_input := false

func _ready():
	randomize()
	#pass_stats(1, 1, 1, 1)

#check state when input is pressed
func _physics_process(delta: float) -> void:
	if stat_screen_displayed:
		if any_input_pressed:
			if not stat_displayed:
				_showstat(time, art, loops, earned)
			elif stat_displayed:
				#_stop(label_num)
				pass

#check for inputs
func _input(event: InputEvent) -> void:
	if event.is_pressed() and not event.is_echo():
		any_input_pressed = true
	elif event.is_released():
		any_input_pressed = false

#take in all the values
func pass_stats(t, a, l, e):
	show()
	stat_screen_displayed = true
	time = t
	art = a
	loops = l
	earned = e

#start the stat stage
func _showstat(time, art, loops, earned):
	stat_displayed = true
	create_tween().tween_property(dim, "color:a", .3, .3)
	create_tween().tween_property(node, "position:y", 0, .3)
	_animate_score(time, time_taken, 2)
	_animate_score(art, artifacts_stolen, 3)
	_animate_score(loops, loops_done, 4)
	_animate_score(earned, amount_earned, 5)
	await get_tree().create_timer(6).timeout
	_show_final_score()

#create label animation for each type of data
func _animate_score(value : int, label : Label, length : int):
	var tween : Tween = create_tween()
	tween.tween_method(_set_label_text.bind(value, label), 0, 100, length)
	tweens.append(tween)

#number animation and final value
func _set_label_text(iterator : int, value : int, label : Label):
	if iterator >= 100:
		label.text = str(value).pad_zeros(5)
	else:
		var rand = randi_range(0, 99999)
		label.text = str(rand).pad_zeros(5)

#show final score
func _show_final_score():
	flash.show()
	score_label.show()
	background_splash.modulate = Color(1, 1, 1, 1)
	create_tween().tween_property(flash, "color", Color(1, 1, 1, 0), 2)
	create_tween().tween_property(score_label, "position", Vector2(1568, 736), 2)
	create_tween().tween_property(score_label, "theme_override_font_sizes/font_size", 250, 2)

#skip animation 
func _stop(label_number : int):
	tweens[label_number].kill()
	if label_num < tweens.size() - 1:
		label_num += 1
	print(label_number)
	
