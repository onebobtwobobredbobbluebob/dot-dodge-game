extends Area2D

class_name Bomb
const EXPLOSION = preload("uid://ckgxiq2knlhco")

var mode: int = randi_range(1, 4)
var speed: float = 3
var angular_vel: float = 3
var damage_cooldown: float = 0
var timer: float = 0
var flash: float = 0
var target_position: Vector2
var starting_position: Vector2
var alive: bool = true
var delete_speed: float = 6

func _ready() -> void:
	#print("spawned bomb")
	find_spawn()
	#target_position = Vector2(randf_range(-GameState.CENTER.x * 0.9, GameState.CENTER.x * 0.9), randf_range(-GameState.CENTER.y * 0.9, GameState.CENTER.y * 0.9))
	while (target_position - GameState.player.position).length() < 250:
		#target_position = Vector2(randf_range(-GameState.CENTER.x * 0.9, GameState.CENTER.x * 0.9), randf_range(-GameState.CENTER.y * 0.9, GameState.CENTER.y * 0.9))
		find_spawn()
func find_spawn():
	if mode == 1:
		position = Vector2(GameState.CENTER.x + 80, randf_range(-GameState.CENTER.y, GameState.CENTER.y))
	elif mode == 2:
		position = Vector2(-(GameState.CENTER.x + 80), randf_range(-GameState.CENTER.y, GameState.CENTER.y))
	elif mode == 3:
		position = Vector2(randf_range(-GameState.CENTER.x, GameState.CENTER.x), GameState.CENTER.y + 80)
	else:
		position = Vector2(randf_range(-GameState.CENTER.x, GameState.CENTER.x), -(GameState.CENTER.y + 80))
		
	var to_center: Vector2 = (Vector2(0, 0) - position)
	to_center = randf_range(to_center.length() * 0.28, to_center.length() * 0.8) * to_center.normalized()
	target_position = position + to_center

func _physics_process(delta: float) -> void:
	#print("still here")
	if (target_position - position).length() > 1:
		position = lerp(position, target_position, 1 - pow(0.00005, delta))
	if GameState.skill_activations[0].activated:
		var magnet = 250 - target_position.distance_to(GameState.player.position)
		if magnet > 0:
			target_position = target_position.move_toward(GameState.player.position, magnet * magnet * delta * 0.05)
	if alive:
		timer += delta
		if timer > 360:
			timer = fmod(timer, 360)
		if timer > 12:
			scale = lerp(scale, Vector2(1, 1) * 0.5, 1 - pow(0.5, delta))
			if fmod(timer, 0.2) > 0.1:
				modulate.a = 1
			else:
				modulate.a = 1 - ((timer - 10) * 2)
			if timer > 15:
				#print("ded")
				delete_speed = 2
				delete()
		scale = Vector2(1, 1) * (1 + cos(timer * 8) * 0.03)
		#target_position.x += 10
		#print(position.x)
		if abs(position.x) > (GameState.CENTER.x + 100):
			#print("dedx")
			queue_free()
		if abs(position.y) > (GameState.CENTER.y + 100):
			#print("dedy")
			queue_free()
		
		if get_overlapping_bodies().has(GameState.player):
			#print("nji4hufbwejh4e")
			delete()
		
		for item in get_overlapping_areas():
			if item is Bomb:
				if timer > item.timer:
					delete()
				else:
					acc_delete()
			if item is BombExplosion:
				delete()
		
			#damage_cooldown = 0.1
			#flash = 0.3
		#damage_cooldown -= delta
		#rotation_degrees += angular_vel
		
		flash = lerp(flash, 0.0, 1 - pow(0.000005, delta))
		$Sprite2D/WhiteOverlay.modulate.a = flash
	else:
		modulate.a -= delta * delete_speed
		scale -= Vector2(1, 1) * delta * (1 + delete_speed / 6.0)
		if modulate.a <= 0:
			acc_delete()
		#print(modulate.a)
	
func delete():
	alive = false
	modulate.a = 1
	GameState.camera.shake += shake() * 0.2
	#GameState.camera.zoom = Vector2(0.9, 0.9)

func acc_delete():
	var explosion = EXPLOSION.instantiate()
	explosion.position = position
	explosion.position += transform.x * 30
	GameState.camera.shake += shake()
	add_sibling(explosion)
	queue_free()

func shake() -> float:
	var dist: float = (position - GameState.player.position).length()
	if dist < 100:
		dist = 100
	var shakey: float = 5000 / dist
	return shakey
