extends Area2D

func _on_Area2D_body_entered(body):
	if "normal" in body.name:
		global.health -= 1
	if "heavy" in body.name:
		global.health -= 1
	if "charger" in body.name:
		global.health -= 1
	if "bomber" in body.name:
		global.health -= 1
