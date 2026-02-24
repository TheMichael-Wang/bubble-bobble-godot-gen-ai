extends Area2D
@export var speed := 200.0
@export var float_speed := 60.0
@export var travel_time := 0.5
var dir := 1
var trapped_enemy: Node2D = null
var horizontal := true
var life_timer := 0.0
func _ready():
	get_tree().create_timer(travel_time).timeout.connect(func(): horizontal = false)
	area_entered.connect(_on_area_entered)
	body_entered.connect(_on_body_entered)
func _process(delta):
	life_timer += delta
	if life_timer >= 3.0:
		if trapped_enemy: trapped_enemy.release()
		queue_free()
	if horizontal: position.x += speed * dir * delta
	else: position.y -= float_speed * delta
	if trapped_enemy: trapped_enemy.position = position
func _on_area_entered(area):
	var target = area.get_parent()
	if target.is_in_group("enemies") and not trapped_enemy:
		trapped_enemy = target
		if trapped_enemy.has_method("trap"): trapped_enemy.trap()
func _on_body_entered(body):
	if trapped_enemy and body.name == "Player":
		trapped_enemy.queue_free()
		get_parent().update_score(100)
		queue_free()
