extends Control


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("inventory"):
		InvManager.player_inv_open = not InvManager.player_inv_open
