extends Node2D

func _ready() -> void:
	$CPUParticles2D.emitting = true
	$CPUParticles2D2.emitting = true

func _process(delta: float) -> void:
	if not $CPUParticles2D.emitting and not $CPUParticles2D2.emitting:
		queue_free()
