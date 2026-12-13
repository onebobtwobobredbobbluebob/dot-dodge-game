extends Node2D

var shake: float = 0
var target_position: Vector2 = position

func _process(delta: float) -> void:
	target_position = lerp(position, GameState.player.position, 1 - pow(0.0000000000000001, delta))
	
	position = target_position + Vector2(randf_range(-shake, shake), randf_range(-shake, shake))
	shake *= 0.92
	if GameState.player.health / GameState.player.max_health < 0.1:
		shake = 1.5
	elif GameState.player.health / GameState.player.max_health < 0.2:
		shake = 0.5
