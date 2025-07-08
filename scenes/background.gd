extends Button
onready var sprite = $Sprite3
var on = preload("res://sprites/buttons/on.png")
var off = preload("res://sprites/buttons/off.png")

func _on_background_pressed():
	if global.background == 0:
		$sound.play()
		sprite.set_texture(on)
		global.background = 1
	elif global.background == 1:
		$sound.play()
		global.background = 0
		sprite.set_texture(off)

func _process(_delta):
	if global.background == 0:
		sprite.set_texture(off)
	if global.background == 1:
		sprite.set_texture(on)
