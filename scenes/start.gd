extends Button

var button = 0

func _process(_delta):
	if self.is_hovered():
		if button == 0:
			$sound.play()
			button = 1
	if not self.is_hovered():
		button = 0
