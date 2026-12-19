extends Node2D

const SKILL_NODE = preload("uid://dt8h3y138sf7s")
var skills: Array[SkillNodeOutside]
var positions: Array[Vector2]
var scales: Array[Vector2]
var order: Array[int]
var orig_pos: Vector2 = position

func _ready() -> void:
	for i in GameState.skill_activations:
		var skill_outside = SKILL_NODE.instantiate()
		skill_outside.skill = i
		skills.append(skill_outside)
		add_child(skill_outside)
	order = [4, 3, 2, 1, 0, 5, 6, 7]
	positions = [Vector2(-120, -75), Vector2(-120, -75), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0), Vector2(0, 0)]
	scales = [Vector2(1.5, 1.5), Vector2(1.7, 1.7), Vector2(1.5, 1.5), Vector2(1.5, 1.5), Vector2(1.5, 1.5), Vector2(1.5, 1.5), Vector2(1.5, 1.5), Vector2(1.5, 1.5)]

func _process(delta: float) -> void:
	for i in skills.size():
		if order[GameState.page] != i:
			skills[i].visible = false
		else:
			skills[i].visible = true
			skills[i].scale = scales[GameState.page]
	position = positions[GameState.page] + orig_pos
		
