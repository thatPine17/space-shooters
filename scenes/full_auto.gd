extends KinematicBody2D

func _physics_process(_delta):
	set_scale(Vector2(3, 3))
	translate(Vector2( - 8, 0))

func _ready():
	$sound.play()

func _on_Area2D_area_entered(area):
	if "player" in area.name:
		global.full_auto = 1
		queue_free()
