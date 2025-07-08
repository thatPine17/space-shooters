extends Node2D
var random = RandomNumberGenerator.new()
var random_y = 0
var random_booster

var charger = preload("res://scenes/charger.tscn")
var normal = preload("res://scenes/normal.tscn")
var heavy = preload("res://scenes/heavy.tscn")
var bomber = preload("res://scenes/bomber.tscn")

var full_auto = preload("res://scenes/full_auto.tscn")
var health_boost = preload("res://scenes/health_boost.tscn")
var damage_boost = preload("res://scenes/damage_boost.tscn")
var speed_boost = preload("res://scenes/speed_boost.tscn")
var full_auto_got = 0

var charger_t = 7
var normal_t = 10
var heavy_t = 13
var bomber_t = 20

func _ready():
	random.randomize()
	
func _process(_delta):
	if global.health == 0:
		queue_free()
	position = (Vector2(1300, random_y))
	
func _on_location_timeout():
	random_y = random.randf_range(20.0, 580.0)
	$location.start(1)


func _on_normal_timeout():
	var normal_instance = normal.instance()
	normal_instance.position = get_global_position()
	get_tree().get_root().call_deferred("add_child", normal_instance)
	$normal.start(normal_t)
	if normal_t > 1:
		normal_t -= 0.3



func _on_charger_timeout():
	var charger_instance = charger.instance()
	charger_instance.position = get_global_position()
	get_tree().get_root().call_deferred("add_child", charger_instance)
	$charger.start(charger_t)
	if charger_t > 1:
		charger_t -= 0.3


func _on_heavy_timeout():
	var heavy_instance = heavy.instance()
	heavy_instance.position = get_global_position()
	get_tree().get_root().call_deferred("add_child", heavy_instance)
	$heavy.start(heavy_t)
	if heavy_t > 1:
		heavy_t -= 0.3



func _on_bomber_timeout():
	var bomber_instance = bomber.instance()
	bomber_instance.position = get_global_position()
	get_tree().get_root().call_deferred("add_child", bomber_instance)
	$bomber.start(bomber_t)
	if bomber_t > 1:
		bomber_t -= 0.3

func _on_booster_timeout():
	if global.hard_mode == 0:
		if full_auto_got == 0:
			random_booster = random.randi_range(1, 4)
		else:
			random_booster = random.randi_range(2, 4)
			
		if random_booster == 1:
			var full_auto_instance = full_auto.instance()
			full_auto_instance.position = get_global_position()
			get_tree().get_root().call_deferred("add_child", full_auto_instance)
			full_auto_got = 1
			
		if random_booster == 2:
			var damage_boost_instance = damage_boost.instance()
			damage_boost_instance.position = get_global_position()
			get_tree().get_root().call_deferred("add_child", damage_boost_instance)
			
		if random_booster == 3:
			var health_boost_instance = health_boost.instance()
			health_boost_instance.position = get_global_position()
			get_tree().get_root().call_deferred("add_child", health_boost_instance)
				
		if random_booster == 4:
			var speed_boost_instance = speed_boost.instance()
			speed_boost_instance.position = get_global_position()
			get_tree().get_root().call_deferred("add_child", speed_boost_instance)
		$booster.start(5)
			
		


func _on_health_timeout():
	global.enemy_health += 1
	$health.start(15)
