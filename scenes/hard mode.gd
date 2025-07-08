extends Button
onready var sprite = $Sprite3
var on = preload("res://sprites/buttons/on.png")
var off = preload("res://sprites/buttons/off.png")


func _on_hard_mode_pressed():
	if global.hard_mode == 0:
		$sound1.play()
		$sound2.play()
		sprite.set_texture(on)
		global.hard_mode = 1
	elif global.hard_mode == 1:
		global.hard_mode = 0
		sprite.set_texture(off)

func _process(_delta):
	if global.hard_mode == 0:
		sprite.set_texture(off)
	if global.hard_mode == 1:
		sprite.set_texture(on)
