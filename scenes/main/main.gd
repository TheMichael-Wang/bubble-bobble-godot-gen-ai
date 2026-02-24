extends Node
@export var menu_scene: PackedScene
@export var level_scene: PackedScene
@export var gameover_scene: PackedScene
var current_scene: Node

func _ready():
	print(menu_scene, level_scene, gameover_scene)
	show_menu()
func show_menu():
	switch_to(menu_scene)
func start_game():
	switch_to(level_scene)
func game_over():
	switch_to(gameover_scene)
func switch_to(scene: PackedScene):
	if current_scene:
		current_scene.queue_free()
	current_scene = scene.instantiate()
	add_child(current_scene)
