extends Sprite2D


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	visible = GameState.skill_activations[3].activated
