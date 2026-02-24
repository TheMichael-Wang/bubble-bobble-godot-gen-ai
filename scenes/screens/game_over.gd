extends Control

func _process(delta):
	if Input.is_action_just_pressed("restart"):
		get_parent().start_game()
