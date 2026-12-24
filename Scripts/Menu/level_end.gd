extends CanvasLayer

func _on_exit_game_button_pressed() -> void:
	get_tree().quit()


func _on_return_to_main_button_pressed() -> void:
	
	get_tree().change_scene_to_packed(load("uid://cwcsbyt7q0kiy"))
