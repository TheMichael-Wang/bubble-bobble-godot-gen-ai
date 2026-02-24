extends Control
func _process(delta):
	if Input.is_action_just_pressed("restart"):
		get_tree().change_scene_to_file("res://scenes/world/level01.tscn")
