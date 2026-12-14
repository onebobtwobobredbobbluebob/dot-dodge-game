extends Label

class_name SkillDisplay

func _ready() -> void:
	GameState.skill_display = self

func _process(delta: float) -> void:
	modulate.a = lerp(modulate.a, 0.0, 1 - pow(0.05, delta))
