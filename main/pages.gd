extends AnimatedSprite2D

func _process(delta: float) -> void:
	$"1".visible = false
	$"2".visible = false
	$"3".visible = false
	$"4".visible = false
	$"5".visible = false
	$"6".visible = false
	$"7".visible = false
	$"8".visible = false
	
	var string: String = str(GameState.page + 1)
	find_child(string).visible = true
