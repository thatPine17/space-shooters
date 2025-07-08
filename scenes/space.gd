extends Sprite

var less_cluttered = preload("res://sprites/space1.png")
var cluttered = preload("res://sprites/space2.png")
var less_cluttered_hard = preload("res://sprites/space3.png")
var cluttered_hard = preload("res://sprites/space4.png")
var sprite = self

func _process(_delta):
	if global.background == 0 and global.hard_mode == 0:
		sprite.set_texture(less_cluttered)
	if global.background == 1 and global.hard_mode == 0:
		sprite.set_texture(cluttered)
	if global.background == 0 and global.hard_mode == 1:
		sprite.set_texture(less_cluttered_hard)
	if global.background == 1 and global.hard_mode == 1:
		sprite.set_texture(cluttered_hard)
