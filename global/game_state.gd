extends Node

const CENTER = Vector2(640, 360)
var camera: Camera2D
var player: CharacterBody2D
var alive: int
var timer: float = 0
var coins: int
var total_coins: int = 0
var player_max_health: int = 100
var heal_spawn_rate: int = 14
var speed: bool = false
var chance_of_deflecting: int = 0
var shop: bool = false
var screen_flash: Sprite2D
var rings_unlocked: int = 0
var skills_tree: Node2D
var skill_dist: float = 150
var skill_activations: Array[Skill]
var background: int = 3
var paused: bool = false
var book: bool = false
var page: int = 0
var heal_items_gathered: int = 0
var time_since_hit: float = 0
var time_since_healthy: float = 0
var laser_dmg: float = 0
var skill_display: SkillDisplay

func _process(delta: float) -> void:
	if not paused:
		timer += delta
		time_since_hit += delta
		time_since_healthy += delta
	skill_unlocks()

func start_game():
	timer = 0
	time_since_hit = 0
	time_since_healthy = 0
	laser_dmg = 0
	if skill_activations[7].activated:
		timer = 40
	coins = 0
	heal_items_gathered = 0
	alive = 1

func skill_unlocks():
	if coins > 10:
		if not skill_activations[0].unlocked:
			if alive == 1:
				skill_display.skill_name = skill_activations[0].name
				skill_display.modulate.a = 50
				skill_activations[0].unlocked = true
	if heal_items_gathered > 15:
		if not skill_activations[5].unlocked:
			if alive == 1:
				skill_display.skill_name = skill_activations[5].name
				skill_display.modulate.a = 50
				skill_activations[5].unlocked = true
	if time_since_hit > 40:
		if not skill_activations[2].unlocked:
			if alive == 1:
				skill_display.skill_name = skill_activations[2].name
				skill_display.modulate.a = 50
				skill_activations[2].unlocked = true
	if laser_dmg > 200:
		if not skill_activations[1].unlocked:
			if alive == 1:
				skill_display.skill_name = skill_activations[1].name
				skill_display.modulate.a = 50
				skill_activations[1].unlocked = true
	if timer > 100:
		if not skill_activations[7].unlocked:
			if alive == 1:
				skill_display.skill_name = skill_activations[7].name
				skill_display.modulate.a = 50
				skill_activations[7].unlocked = true
	if time_since_healthy > 20:
		if not skill_activations[3].unlocked:
			if alive == 1:
				skill_display.skill_name = skill_activations[3].name
				skill_display.modulate.a = 50
				skill_activations[3].unlocked = true
	if timer > 140:
		if not skill_activations[4].unlocked:
			if alive == 1:
				skill_display.skill_name = skill_activations[4].name
				skill_display.modulate.a = 50
				skill_activations[4].unlocked = true
	if timer > 160:
		if not skill_activations[6].unlocked:
			if alive == 1:
				skill_display.skill_name = skill_activations[6].name
				skill_display.modulate.a = 50
				skill_activations[6].unlocked = true
