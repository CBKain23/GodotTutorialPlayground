extends Node

var score: int = 0

var scene_to_load: PackedScene = load("uid://c7hck0urcu2cc")

var mainmenu : PackedScene = load("uid://dfwjyyy2lj3y4")

var levelend : PackedScene = load("uid://dv22kr0y03tch")

@onready var pauseMenu : PackedScene = load("uid://dwrpmtj0mawui")



var player: Player = null

var playerHealth: int = 5

var globalGravity: float = 600

var isPlayerReady : bool = false

func isInGame():
	pass


func _ready() -> void:
	self.process_mode = Node.PROCESS_MODE_ALWAYS

func _process(delta: float) -> void:
	
	DisplayPauseMenu()

func game_over():
	get_tree().reload_current_scene()

func DisplayPauseMenu():
	
	if get_tree().paused == true:
		return
	
	if isPlayerReady == true:
		if Input.is_action_just_pressed("pause_game"):
			get_tree().paused = !get_tree().paused
		
		if get_tree().paused:
			get_tree().root.add_child(pauseMenu.instantiate())
			
	

func setPlayer(character: CharacterBody2D):
	player = character


func getPlayer():
	return player
