extends Area2D

class_name Saw
const EXPLOSION = preload("uid://brk38ev5nd2cg")
var mode: bool = randf_range(0, 2) > 1
var speed: float = 3
var angular_vel: float = 300
var damage_cooldown: float = 0
var flash: float = 0
func _ready() -> void:
	var y = randf_range(-GameState.CENTER.y, GameState.CENTER.y)
	if randf_range(0, 1) < 0.6:
		y = randf_range(0, GameState.CENTER.y)
		if randf_range(0, 1) < 0.2:
			y = randf_range(GameState.CENTER.y * 0.5, GameState.CENTER.y)
	if mode:
		position = Vector2(GameState.CENTER.x + 80, y)
	else:
		position = Vector2(-(GameState.CENTER.x + 80), y)

func _physics_process(delta: float) -> void:
	var actual_speed = speed * (1 + (GameState.timer / 40))
	if actual_speed > 15:
		actual_speed = 15
	if mode:
		position.x -= speed 
	else:
		position.x += speed
	
	$Particles/CPUParticles2D.emitting = false
	
	if abs(position.x) > (GameState.CENTER.x + 100):
		#print("dedx")
		queue_free()
	if abs(position.y) > (GameState.CENTER.y + 100):
		#print("dedy")
		queue_free()
	
	if get_overlapping_bodies().has(GameState.player):
		particles()
		#print("nji4hufbwejh4e")
		if damage_cooldown < 0:
			if GameState.camera.shake < 30:
				GameState.player.get_hit(1, 0.7, 3)
			else:
				GameState.player.get_hit(1, 0.7, 0)
			damage_cooldown = 0.1
			flash = 0.3
	for item in get_overlapping_areas():
		if item is Laser:
			item.flash = 0.1
			GameState.camera.shake += shake()
			delete()
		if item is Orbital:
			item.flash = 1.5
			GameState.camera.shake += shake() * 0.65
			delete()
		if item is Bomb:
			item.flash = 0.6
			GameState.camera.shake += shake() * 0.65
			item.delete()
			delete()
		if item is BombExplosion:
			item.flash = 0.6
			GameState.camera.shake += shake() * 0.65
			delete()
	damage_cooldown -= delta
	
	flash = lerp(flash, 0.0, 1 - pow(0.000005, delta))
	$Sprite2D/WhiteOverlay.modulate.a = flash

func _process(delta: float) -> void:
	rotation_degrees += angular_vel * delta
	$Particles.rotation_degrees -= angular_vel * delta


func delete():
	var explosion = EXPLOSION.instantiate()
	explosion.position = position
	explosion.position += transform.x * 30
	#GameState.camera.zoom = Vector2(0.9, 0.9)
	add_sibling(explosion)
	queue_free()

func shake() -> float:
	var dist: float = (position - GameState.player.position).length()
	if dist < 100:
		dist = 100
	var shake: float = 2000 / dist
	return shake
func particles():
	$Particles/CPUParticles2D.emitting = true
	var angle = position.direction_to(GameState.player.position).angle()
	$Particles.rotation = angle - rotation
	#print(rotation)
	var l = (position - GameState.player.position).length()
	$Particles/CPUParticles2D.position.x = l - 40
	
	
