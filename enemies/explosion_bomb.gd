extends Node2D

var timer: float = 0

func _ready() -> void:
	$CPUParticles2D.emitting = true
	$CPUParticles2D2.emitting = true
	$CPUParticles2D3.emitting = true

func _process(delta: float) -> void:
	if not $CPUParticles2D.emitting and not $CPUParticles2D2.emitting and not $CPUParticles2D3.emitting:
		timer += delta
	else:
		$CPUParticles2D/WhiteOverlay.modulate.a = $Area2D.flash
		$CPUParticles2D2/WhiteOverlay.modulate.a = $Area2D.flash
		GameState.camera.shake += delta * 10
	
	$Area2D.flash += $Area2D2.flash
	$Area2D2.flash = 0
	
	if timer > 2:
		queue_free()
