extends Area2D

signal levelComplete

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("Player"):
		return
	levelComplete.emit()
	get_tree().change_scene_to_packed(GameManager.mainmenu)

func _process(delta: float) -> void:
	pass
