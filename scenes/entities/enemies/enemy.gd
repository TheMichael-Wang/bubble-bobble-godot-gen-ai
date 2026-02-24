extends CharacterBody2D
@export var speed := 80.0
@export var gravity := 900.0
var dir := -1
var trapped := false
func _physics_process(delta):
	if trapped: return
	if not is_on_floor(): velocity.y += gravity * delta
	velocity.x = speed * dir
	move_and_slide()
	if is_on_wall():
		dir *= -1
		$Sprite2D.flip_h = dir > 0
func trap():
	trapped = true
	velocity = Vector2.ZERO
	collision_layer = 0
	collision_mask = 0
	$Sprite2D.modulate = Color.AQUA
func release():
	trapped = false
	collision_layer = 2
	collision_mask = 255
	$Sprite2D.modulate = Color.WHITE
func _on_area_2d_body_entered(body):
	if body.name == "Player" and not trapped: body.hurt()
