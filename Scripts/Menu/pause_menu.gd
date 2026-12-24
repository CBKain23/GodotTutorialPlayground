extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_return_to_game_button_pressed() -> void:
	
	get_tree().paused = false
	
	queue_free()


func _on_return_to_main_menu_button_pressed() -> void:
	
	get_tree().change_scene_to_packed(GameManager.mainmenu)
	get_tree().paused = false
	queue_free()
