extends Control

@export var mainMenu : PackedScene
@export var levelEnd : PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	add_child(mainMenu.instantiate())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
