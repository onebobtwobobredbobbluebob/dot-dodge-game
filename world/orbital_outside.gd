extends Node2D


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	$Orbital.visible = GameState.skill_activations[4].activated
	$Orbital2.visible = GameState.skill_activations[4].activated
	pass
