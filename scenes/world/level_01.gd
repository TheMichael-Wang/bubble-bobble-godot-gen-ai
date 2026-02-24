extends Node2D
var score := 0
func _ready():
	update_score(0)
	update_lives($Player.lives)
func update_score(v):
	score += v
	$HUD.set_score(score)
	check_victory()
func update_lives(v):
	$HUD.set_lives(v)
func check_victory():
	if get_tree().get_nodes_in_group("enemies").size() <= 1:
		get_tree().reload_current_scene()
func game_over():
	get_tree().change_scene_to_file("res://scenes/screens/GameOver.tscn")
