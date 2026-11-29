extends CPUParticles2D

func _process(delta: float) -> void:
	visible = GameState.skill_activations[2].activated
