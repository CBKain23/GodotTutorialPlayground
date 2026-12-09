extends CharacterBody2D


@export var move_direction : Vector2
@export var move_speed : float = 50.0

@onready var start_pos : Vector2 = global_position
@onready var target_pos : Vector2 = global_position + move_direction

@export var enemy_damage : int = 1

func getEnemyDamage():
	
	return enemy_damage

func _physics_process(delta: float) -> void:
	global_position = global_position.move_toward(target_pos, move_speed * delta)
	
	if global_position == target_pos:
		if target_pos == start_pos:
			target_pos = start_pos + move_direction
		else:
			target_pos = start_pos


#func _on_body_entered(body: Node2D) -> void:
	#if not body.is_in_group("Player"):
		#return
	#
	#print("Oh! I got hit!")
	#body.take_damage(1)


#func _on_hit_box_body_entered(body: Node2D) -> void:
	#if not body.is_in_group("Player"):
		#return
	#
	#print("Oh! I just got hit!")
	#body.take_damage(1)
