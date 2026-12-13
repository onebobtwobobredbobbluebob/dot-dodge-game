extends CPUParticles2D

func _ready() -> void:
	finished.connect(hide_overlay)

func _process(delta: float) -> void:
	if emitting:
		$WhiteOverlay.visible = true

func hide_overlay():
	$WhiteOverlay.visible = false
