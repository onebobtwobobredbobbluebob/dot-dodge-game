extends Node2D

const SKILL_BOARD_NOTCH = preload("uid://h01cm0v8stnn")
var x_count: int = 14
var y_count: int = 3
var orig_pos: Vector2 = position

func _ready() -> void:
	print(orig_pos)
	position = Vector2(0, 0)
	GameState.skills_tree = self
	var dist: float = GameState.skill_dist
	var y_dist: float = sin(PI / 3) * dist
	for i in y_count + 1:
		for j in x_count + i % 2:
			var notch = SKILL_BOARD_NOTCH.instantiate()
			#print(-x_count/2.0 + j)
			notch.position.x = ((-x_count/2.0 + j + (1 - i % 2) * 0.5) * dist)
			notch.position.y = ((-y_count/2.0 + i) * y_dist)
			notch.position += orig_pos / scale
			#print((notch.position * scale) - Vector2(131, 131) * 0.15)
			if not((j > 12 and i < 2) or (i == 2 and j > 11)):
				add_child(notch)
				
			
			
func _process(delta: float) -> void:
	pass
