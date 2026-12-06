extends Node2D

var target_alpha: float = 1

func _physics_process(delta: float) -> void:
	var x: float
	if GameState.player.temp_health < 0:
		GameState.player.temp_health = 0
	if GameState.player.temp_health == GameState.player.max_health / 2.0:
		x = -3
	elif GameState.player.temp_health == 0:
		x = -236
	else:
		x = (GameState.player.temp_health / (GameState.player.max_health / 2.0)) * 230 + -233
	
	$Sprite2D3/HealthInsidesLaser.position.x = min((0.1) * 230 + -233, x)

	$Sprite2D3/HealthHealEffect.position.x += (x - $Sprite2D3/HealthHealEffect.position.x) * 0.05
	if $Sprite2D3/HealthInsides.position.x > x:
		$Sprite2D3/HealthInsides.position.x += (x - $Sprite2D3/HealthInsides.position.x) * 0.05
	else:
		if abs(x - $Sprite2D3/HealthHealEffect.position.x) < 7:
			$Sprite2D3/HealthInsides.position.x += ($Sprite2D3/HealthHealEffect.position.x - $Sprite2D3/HealthInsides.position.x) * 0.1
	if abs(x - $Sprite2D3/HealthInsides.position.x) < 0.8:
		$Sprite2D3/HealthFlashEffect.position.x += ($Sprite2D3/HealthInsides.position.x - $Sprite2D3/HealthFlashEffect.position.x) * 0.1
	if x - $Sprite2D3/HealthInsides.position.x > 7:
		$HealParticles.emitting = true
	if target_alpha <= 1 and (abs(x - $Sprite2D3/HealthFlashEffect.position.x) < 15):
		modulate.a = lerp(modulate.a, target_alpha, 1 - pow(0.05, delta))
	else:
		modulate.a = 1
