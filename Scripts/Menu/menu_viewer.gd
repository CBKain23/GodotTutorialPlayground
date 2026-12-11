extends Control

@onready var mainMenu : PackedScene = load("uid://dfwjyyy2lj3y4")
@onready var levelEnd : PackedScene = load("uid://dv22kr0y03tch")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	add_child(mainMenu.instantiate())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
