extends Button
onready var sprite = $Sprite3
var on = preload("res://sprites/buttons/on.png")
var off = preload("res://sprites/buttons/off.png")

func _on_sound_pressed():
	if global.sound == 0:
		$sound.play()
		sprite.set_texture(on)
		global.sound = 1
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), 0)
	elif global.sound == 1:
		$sound.play()
		global.sound = 0
		sprite.set_texture(off)
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), - 100000)

func _process(_delta):
	if global.sound == 0:
		sprite.set_texture(off)
	if global.sound == 1:
		sprite.set_texture(on)
