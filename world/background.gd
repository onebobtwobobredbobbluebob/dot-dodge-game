extends Sprite2D

var backgrounds: Array[Texture2D] = [load("res://assets/backgrounds/background.png"), load("res://assets/backgrounds/outdoors.png"), load("res://assets/backgrounds/antique.png"), load("res://assets/backgrounds/spooky.png")]

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	texture = backgrounds[GameState.background]
