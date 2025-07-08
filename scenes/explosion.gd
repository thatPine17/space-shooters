extends AnimatedSprite


func _ready():
	set_scale(Vector2(2, 2))
	$sound.play()


func _on_explosion_animation_finished():
	queue_free()
