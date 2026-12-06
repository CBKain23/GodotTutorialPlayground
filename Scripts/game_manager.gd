extends Node

var score: int = 0

var scene_to_load: PackedScene = load("uid://c7hck0urcu2cc")

var mainmenu : PackedScene = load("uid://dfwjyyy2lj3y4")

var levelend : PackedScene = load("uid://dv22kr0y03tch")

var player: CharacterBody2D = null

var playerHealth: int = 5

var globalGravity: float = 600

func game_over():
	get_tree().reload_current_scene()


func setPlayer(char: CharacterBody2D):
	player = char


func getPlayer():
	return player
