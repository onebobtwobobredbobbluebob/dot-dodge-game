extends Node2D

var timer: float = 0

func _ready() -> void:
	$CPUParticles2D.emitting = true
	$CPUParticles2D2.emitting = true
	$CPUParticles2D3.emitting = true

func _process(delta: float) -> void:
	if not $CPUParticles2D.emitting and not $CPUParticles2D2.emitting and not $CPUParticles2D3.emitting:
		$Area2D/CollisionShape2D.disabled = true
		timer += delta
	else:
		$Area2D/CollisionShape2D.disabled = false
		$CPUParticles2D/WhiteOverlay.modulate.a = $Area2D.flash
		$CPUParticles2D2/WhiteOverlay.modulate.a = $Area2D.flash
		$GameState.camera.shake += 14
	
	if timer > 2:
		queue_free()
