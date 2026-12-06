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

func _process(delta: float) -> void:
	if not paused:
		timer += delta

func start_game():
	timer = 0
	if skill_activations[7].activated:
		timer = 40
	coins = 0
	alive = 1
