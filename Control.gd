extends Control



func _on_start_button_up():
	get_tree().change_scene("res://scenes/world.tscn")
	return


func _on_quit_button_up():
	get_tree().quit()

func _on_settings_button_up():
	get_tree().change_scene("res://scenes/settings.tscn")
	return


func _on_credits_button_up():
	get_tree().change_scene("res://scenes/credits.tscn")
	return
