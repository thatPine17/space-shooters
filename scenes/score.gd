extends RichTextLabel
var full_auto = 0
func _process(_delta):
	set_text("score:     health:     damage:     speed:     full auto:     enemy health modifier:")

	if global.full_auto == 0:
		full_auto = "off"
	if global.full_auto == 1:
		full_auto = "on"
	
	newline()
	add_text(str(global.score) + "\t" + str(global.health) + "\t" + str(global.damage) + "\t" + str(global.speed) + "\t" + full_auto + "\t" + str(global.enemy_health))


