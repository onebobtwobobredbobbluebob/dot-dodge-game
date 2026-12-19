extends Node2D

const ROCKET = preload("uid://bjiycc2ry3noy")
const SAW = preload("uid://hvx68dliwpai")
const HEAL = preload("uid://bb25hrqjtx7yw")
const LASER = preload("uid://d1ulw7nutlcgd")
const COIN = preload("uid://dbi12jt85ok7w")
const NEW_SKILL = preload("uid://b2inx1i6e3m4h")
const BOMB = preload("uid://bopw12vkrdp28")

var timer: float = 0
var timer2: float = 0
var timer3: float = 0
var timer4: float = 0
var timer5: float = 0
var timer6: float = 0
var timer7: float = 0
var goal: float = 4
var goal2: float = 30
var goal3: float = 22
var goal4: float = 55
var goal5: float = 15
var goal6: float = randf_range(10400, 20050)
var goal7: float = 60
var started = true

func _ready() -> void:
	$Player.screen_flash.connect(GameState.screen_flash.flash_50)
	goal = 4 - 3 * int(GameState.skill_activations[7].activated)
	goal2 = 30 - 15 * int(GameState.skill_activations[7].activated)
	goal3 = 22 - 18 * int(GameState.skill_activations[7].activated)
	goal4 = 55 - 40 * int(GameState.skill_activations[7].activated)
	goal7 = 60 - 40 * int(GameState.skill_activations[7].activated)

func start_game():
	started = true
	#timer = 0
	#timer2 = 0
	#timer3 = 0
	#timer4 = 0
	#timer5 = 0
	#goal = 4
	#goal2 = 30
	#goal3 = 22
	#goal4 = 55
	#goal5 = 15

func _process(delta: float) -> void:
	$Orbital.position = lerp($Orbital.position, $Player.position, 1 - pow(0.0000000000005, delta))
	if started:
		if timer > goal:
			add_item(ROCKET, round(randf_range(1, 1 + (GameState.timer / 40))))
			goal = randf_range(2 / (1 + (GameState.timer / 20)), 7 / (1 + (GameState.timer / 40)))
			timer = 0
		
		if timer2 > goal2:
			add_item(HEAL, 1)
			goal2 = randf_range(GameState.heal_spawn_rate, GameState.heal_spawn_rate + 12)
			timer2 = 0
			
		if timer3 > goal3:
			add_item(SAW, min(round(randf_range(1, 1 + (GameState.timer / 60))), 3))
			goal3 = randf_range(max(5 / (1 + (GameState.timer / 20)), 1.5), max(10 / (1 + (GameState.timer / 40)), 3))
			timer3 = 0
			
		if timer4 > goal4:
			add_item(LASER, min(round(randf_range(1, 1 + ((GameState.timer - 60) / 60))), 3))
			goal4 = randf_range(10, 40)
			timer4 = 0
			
		if timer5 > goal5:
			add_item(COIN, min(round(randf_range(1, max(1 + ((GameState.timer - 40) / 50), 1))), 3))
			goal5 = randf_range(max(25 / (1 + (GameState.timer / 60)), 6), max(30 / (1 + ((GameState.timer - 60) / 80)), 10))
			timer5 = 0
			
		if timer6 > goal6:
			add_item(NEW_SKILL, 1)
			goal6 = randf_range(70, 120)
			timer6 = 0
		
		if timer7 > goal7:
			add_item(BOMB, min(round(randf_range(1, 1 + ((GameState.timer - 50) / 30))), 5))
			#goal7 = 1
			goal7 = randf_range(max(5 / (1 + (GameState.timer / 60)), 6), max(15 / (1 + ((GameState.timer - 80) / 80)), 10))
			timer7 = 0
		#print(goal7)
		
		timer += delta
		timer2 += delta
		timer3 += delta
		timer4 += delta
		timer5 += delta
		timer6 += delta
		timer7 += delta
		
		
func add_item(ITEM: PackedScene, amount: int):
	for i in range(amount):
		var item = ITEM.instantiate()
		$Enemies.add_child(item)
