extends Label

class_name SkillDisplay

var skill_name: String = "idk smt ig"

func _ready() -> void:
	modulate.a = 0
	GameState.skill_display = self

func _process(delta: float) -> void:
	modulate.a = lerp(modulate.a, 0.0, 1 - pow(0.05, delta))
	text = "New Skill Unlocked!" + "\n" + skill_name
	
