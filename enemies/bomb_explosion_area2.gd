extends Area2D

class_name BombExplosion

var damage_cooldown: float = 0
var flash: float = 0
var timer: float = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if timer < 0.14:
		$CollisionShape2D.disabled = false
	else:
		$CollisionShape2D.disabled = true
	timer += delta
