extends Node2D

var timer: float = 0

func _ready() -> void:
	$CPUParticles2D.emitting = true
	$CPUParticles2D2.emitting = true

func _process(delta: float) -> void:
	if not $CPUParticles2D.emitting and not $CPUParticles2D2.emitting:
		timer += delta
	if timer > 2:
		queue_free()
