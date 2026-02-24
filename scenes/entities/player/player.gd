extends CharacterBody2D
@export var speed := 200.0
@export var jump_velocity := -400.0
@export var gravity := 900.0
@export var bubble_scene: PackedScene
var facing := 1
var lives := 3
func _physics_process(delta):
	if not is_on_floor(): velocity.y += gravity * delta
	var input_dir = Input.get_axis("move_left", "move_right")
	if input_dir != 0: facing = sign(input_dir)
	velocity.x = input_dir * speed
	if Input.is_action_just_pressed("jump") and is_on_floor(): velocity.y = jump_velocity
	move_and_slide()
func _input(event):
	if event.is_action_pressed("fire"): shoot()
func shoot():
	var b = bubble_scene.instantiate()
	b.position = position + Vector2(20 * facing, 0)
	b.dir = facing
	get_parent().add_child(b)
func hurt():
	lives -= 1
	get_parent().update_lives(lives)
	if lives <= 0: get_parent().game_over()
