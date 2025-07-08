extends KinematicBody2D
var health = global.enemy_health + 4
var a = position.x
var explosion1 = preload("res://scenes/explosion.tscn")
var explosion2 = preload("res://scenes/explosion.tscn")
var explosion3 = preload("res://scenes/explosion.tscn")
var explosion4 = preload("res://scenes/explosion.tscn")
var explosion5 = preload("res://scenes/explosion.tscn")
	
func _ready():
	set_scale(Vector2(2, 2))
	
func _physics_process(_delta):
	a = position.x
	translate(Vector2( - 6, 0))
	if a < 75:
		health = 0
		
	if health == 0:
		var explosion1_instance = explosion1.instance()
		explosion1_instance.position = get_global_position() - Vector2(0, 80)
		get_tree().get_root().call_deferred("add_child", explosion1_instance)

		var explosion2_instance = explosion2.instance()
		explosion2_instance.position = get_global_position() - Vector2(0, 40)
		get_tree().get_root().call_deferred("add_child", explosion2_instance)

		var explosion3_instance = explosion3.instance()
		explosion3_instance.position = get_global_position()
		get_tree().get_root().call_deferred("add_child", explosion3_instance)

		var explosion4_instance = explosion4.instance()
		explosion4_instance.position = get_global_position() + Vector2(0, 40)
		get_tree().get_root().call_deferred("add_child", explosion4_instance)

		var explosion5_instance = explosion5.instance()
		explosion5_instance.position = get_global_position() + Vector2(0, 80)
		get_tree().get_root().call_deferred("add_child", explosion5_instance)

		global.score += 1
		queue_free()



func _on_Area2D_area_entered(_area):
	health -= 1

