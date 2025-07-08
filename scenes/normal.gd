extends KinematicBody2D
var health = global.enemy_health + 2
var a = position.x
var bullet = preload("res://scenes/enemy_bullet.tscn")
var explosion = preload("res://scenes/explosion.tscn")
	
func _ready():
	set_scale(Vector2(2, 2))

	
func _physics_process(_delta):
	a = position.x
	translate(Vector2( - 3, 0))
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


func _on_Timer_timeout():
	shoot()

func shoot():
	var bullet_instance = bullet.instance()
	bullet_instance.position = get_global_position()
	get_tree().get_root().call_deferred("add_child", bullet_instance)
	$Timer.start(2)
