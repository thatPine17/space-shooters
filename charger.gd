extends KinematicBody2D
var health = global.enemy_health
var a = position.x
func _ready():
	set_scale(Vector2(2, 2))
	health = 2

var explosion = preload("res://scenes/explosion.tscn")
	
func _physics_process(_delta):
	a = position.x
	translate(Vector2( - 8, 0))
	if a < 75:
		health = 0
		
	if health == 0:
		var explosion_instance = explosion.instance()
		explosion_instance.position = get_global_position()
		get_tree().get_root().call_deferred("add_child", explosion_instance)
		global.score += 1
		queue_free()



func _on_Area2D_area_entered(_area):
	health -= 1
