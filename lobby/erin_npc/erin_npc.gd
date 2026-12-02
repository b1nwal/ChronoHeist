extends CharacterBody2D

signal dialog

func can_interact(player: Player) -> bool:
	return true

func interact(player: Player) -> bool:
	if not can_interact(player):
		return false
	dialog.emit()
	return true
