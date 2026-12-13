extends Area2D

var damage_cooldown: float = 0
var flash: float = 0

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if get_overlapping_bodies().has(GameState.player):
		var dmg = 6
		if damage_cooldown < 0:
			if GameState.camera.shake < 30:
				GameState.player.get_hit(dmg, 0.7, 3)
			else:
				GameState.player.get_hit(dmg, 0.7, 0)
			damage_cooldown = 0.2
			flash = 0.3
		damage_cooldown -= delta
	flash = lerp(flash, 0.0, 1 - pow(0.000005, delta))
