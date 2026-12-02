extends CanvasLayer

@onready var erin_overlay : Sprite2D = $ErinOverlay
@onready var dialog_box : Sprite2D = $DialogBox
@onready var dialog : Label = $DialogBox/Dialog

var state = 0;

func _on_erin_handler_dialog() -> void:
	# ideally stop the player movement inputs here
	erin_overlay.show();
	dialog_box.show();
	advance_dialog();

func advance_dialog():
	if (state == 0): # change this to a hashmap later obviously
		dialog.text = "What do you want?"
	elif (state == 1):
		dialog.text = "I am speaking with you."
	elif (state == 2):
		dialog.text = "Get out of my face."
	elif (state == 3):
		erin_overlay.hide();
		dialog_box.hide();
		state = -1
	state += 1
