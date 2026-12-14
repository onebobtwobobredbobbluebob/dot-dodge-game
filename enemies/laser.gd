extends Area2D

class_name Laser
var timer: float
var damage_cooldown: float = 0
var flash: float = 0
var target_height: float = 1

func _ready() -> void:
	position.x = randf_range(-GameState.CENTER.x * 0.3, GameState.CENTER.x * 0.3)
	position.y = randf_range(-GameState.CENTER.y * 0.3, GameState.CENTER.y * 0.3)
	rotation_degrees = randf_range(0, 360)
	scale.y = 4
	modulate.a = 0
	$CollisionShape2D.disabled = true

func _physics_process(delta: float) -> void:
	if abs(position.x) > (GameState.CENTER.x + 100):
		#print("dedx")
		queue_free()
	if abs(position.y) > (GameState.CENTER.y + 100):
		#print("dedy")
		queue_free()
	
	if timer < 2:
		$Sprite2D.frame = 2
		modulate.a = lerp(modulate.a, 0.5, 1 - pow(0.0005, delta))
		target_height = 1
	elif timer < 5:
		if $Sprite2D.frame == 2:
			if GameState.camera.shake < 30:
				GameState.camera.shake += 12
			scale.y = 1.5
		$CollisionShape2D.disabled = false
		$Sprite2D.frame = 0
		modulate.a = 1
		if get_overlapping_bodies().has(GameState.player):
			var dmg = 3
			if GameState.skill_activations[1].activated and (GameState.player.health / GameState.player.max_health) < 0.1:
				dmg = 0
				if damage_cooldown < 0:
					if GameState.camera.shake < 30:
						GameState.player.get_hit(dmg, 0.7, 0.3)
					else:
						GameState.player.get_hit(dmg, 0.7, 0)
					GameState.player.laser_shield()
					damage_cooldown = 0.07
					flash = 0.4
			else:
				if damage_cooldown < 0:
					if GameState.camera.shake < 30:
						if GameState.player.health > 0:
							GameState.laser_dmg += dmg
						GameState.player.get_hit(dmg, 0.7, 3)
					else:
						if GameState.player.health > 0:
							GameState.laser_dmg += dmg
						GameState.player.get_hit(dmg, 0.7, 0)
					damage_cooldown = 0.014
					flash = 0.4
		damage_cooldown -= delta
	else:
		if $Sprite2D.frame == 0:
			if GameState.camera.shake < 30:
				GameState.camera.shake += 10
		$CollisionShape2D.disabled = true
		scale.y = 1.2
		$Sprite2D.frame = 1
		if timer > 5.5:
			modulate.a -= delta
		if modulate.a <= 0:
			queue_free()
	flash = lerp(flash, 0.0, 1 - pow(0.000005, delta))
	$Sprite2D/WhiteOverlay.modulate.a = flash

	scale.y = lerp(scale.y, target_height, 1 - pow(0.00004, delta))

	timer += delta
