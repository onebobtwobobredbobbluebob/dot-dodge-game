extends Sprite2D

var flash: float = 0
var alpha: float = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	flash = lerp(flash, 0.0, 1 - pow(0.000000005, delta))
	$WhiteOverlay.modulate.a = flash
	
	alpha = lerp(alpha, 0.0, 1 - pow(0.005, delta))
	modulate.a = alpha
