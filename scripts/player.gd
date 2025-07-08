extends KinematicBody2D

var bullet = preload("res://scenes/bullet.tscn")
var explosion = preload("res://scenes/explosion.tscn")
var full_auto = 1
func _ready():
	global.score = 0
	set_scale(Vector2(2, 2))
	global.health = 5
	global.full_auto = 0
	global.speed = 3
	global.damage = 1
	
func _process(delta):

	if full_auto > 0:
		full_auto -= delta
	if global.health <= 0:
		global.health = 0
		var explosion_instance = explosion.instance()
		explosion_instance.position = get_global_position()
		get_tree().get_root().call_deferred("add_child", explosion_instance)
		queue_free()
	
func _physics_process(_delta):
	get_input()
	position.x = 50


func get_input():
	if Input.is_action_pressed("up"):
		translate(Vector2(0, - global.speed))
		rotation_degrees = 325

	if Input.is_action_pressed("down"):
		translate(Vector2(0, global.speed))
		rotation_degrees = 45
		
	if Input.is_action_pressed("1"):
		position = Vector2(50, 50)

	if Input.is_action_pressed("2"):
		position = Vector2(50, 300)

	if Input.is_action_pressed("3"):
		position = Vector2(50, 540)
		
	if global.full_auto == 1:
		if full_auto <= 0:
			if Input.is_action_pressed("shoot"):
				var bullet_instance = bullet.instance()
				bullet_instance.position = get_global_position()
				get_tree().get_root().call_deferred("add_child", bullet_instance)
				full_auto = 0.2
				
	if global.full_auto == 0:
		if Input.is_action_just_pressed("shoot"):
			var bullet_instance = bullet.instance()
			bullet_instance.position = get_global_position()
			get_tree().get_root().call_deferred("add_child", bullet_instance)

	if not Input.is_action_pressed("down") and not Input.is_action_pressed("up"):
		rotation_degrees = 0
	if Input.is_action_pressed("down") and Input.is_action_pressed("up"):
		rotation_degrees = 0

