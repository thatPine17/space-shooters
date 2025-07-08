extends RichTextLabel

func _ready():
	visible = false
	
func _process(_delta):
	if global.health == 0:
		visible = true
		$Timer.start(3)
	if global.health <= 0:
		global.health = 0


func _on_Timer_timeout():
	if global.health <= 0:
		get_tree().quit()
