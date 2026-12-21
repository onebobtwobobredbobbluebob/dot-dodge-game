extends Node2D

func _physics_process(delta: float) -> void:
	if GameState.skill_activations[6].activated and GameState.player.temp_health > 0:
		$TempBar.visible = true
		$TempBar.target_alpha = 1
		
	else:
		if not GameState.skill_activations[6].activated:
			$TempBar.visible = false
		else:
			$TempBar.target_alpha = 0
	var x: float
	if GameState.player.health < 0:
		GameState.player.health = 0
	if GameState.player.health == GameState.player.max_health:
		x = -3
	elif GameState.player.health == 0:
		x = -236
	else:
		x = (GameState.player.health / GameState.player.max_health) * 230 + -233
	
	$Sprite2D3/HealthInsidesLaser.position.x = min((0.1) * 230 + -233, x)
	
	if GameState.skill_activations[8].activated:
		$Sprite2D3/HealthHalfMark.visible = true
		$OutlineSpeedSymbol2.visible = true
		if (GameState.player.health / GameState.player.max_health) < 0.5:
			$OutlineSpeedSymbol.visible = true
		else:
			$OutlineSpeedSymbol.visible = false
	else:
		$Sprite2D3/HealthHalfMark.visible = false
		$OutlineSpeedSymbol2.visible = false
	
	$Sprite2D3/HealthHalfMark.position.x = min((0.5) * 230 + -233, x)
	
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
	if GameState.player.health > 0:
		$HealParticles2.emitting = false
		if GameState.skill_activations[2].activated:
			GameState.player.health += (GameState.player.max_health / 100) * delta * 1.6
			if GameState.player.health < GameState.player.max_health:
				$HealParticles2.emitting = true
		else:
			GameState.player.health += (GameState.player.max_health / 100) * delta * 0.5
