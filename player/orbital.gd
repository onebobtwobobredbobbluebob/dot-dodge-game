extends Area2D

class_name Orbital

@export var timer = 0
var flash: float = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	timer += delta * 160
	if timer > 360:
		timer = fmod(timer, 360)
	position.x = cos(deg_to_rad(timer)) * 100
	position.y = sin(deg_to_rad(timer)) * 100
	flash = lerp(flash, 0.0, 1 - pow(0.000005, delta))
	$Sprite2D/WhiteOverlay.modulate.a = flash
	$CollisionShape2D.disabled = not visible
