extends KinematicBody2D
var velocity = Vector2( - 5, 0)
var explosion = 0
var explosion_1 = preload("res://sprites/explosions/explosion 1.png")
var explosion_2 = preload("res://sprites/explosions/explosion 2.png")
var immunity = 0
onready var sprite = $Sprite

func _process(_delta):
	if explosion == 0:
		translate(Vector2( - 15, 0))
		
func _on_Area2D_body_entered(body):
	if "player" in body.name:
		if immunity == 1:
			explosion = 1
			$sound.play()
			sprite.set_texture(explosion_1)
			$Timer1.start(0.5)
			global.health -= 1
				
func _on_Timer1_timeout():
	if immunity == 1:
		sprite.set_texture(explosion_2)
		immunity = 2
		$Timer1.start(0.5)
	elif immunity == 0:
		immunity = 1
	elif immunity == 2:
		queue_free()

