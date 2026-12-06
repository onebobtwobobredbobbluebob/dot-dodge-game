extends Node2D


func _ready() -> void:
	$PrevPage.pressed.connect(prev)
	$NextPage.pressed.connect(next)

func _process(delta: float) -> void:
	if GameState.page >= 7:
		$NextPage.modulate = Color(0.9, 0.594, 0.594, 1.0)
		$NextPage.animation_disabled = true
	else:
		$NextPage.modulate = Color(1.0, 1.0, 1.0, 1.0)
		$NextPage.animation_disabled = false
	if GameState.page <= 0:
		$PrevPage.modulate = Color(0.9, 0.594, 0.594, 1.0)
		$PrevPage.animation_disabled = true
	else:
		$PrevPage.modulate = Color(1.0, 1.0, 1.0, 1.0)
		$PrevPage.animation_disabled = false
	
	if GameState.page < 0:
		GameState.page = 0
	if GameState.page > 7:
		GameState.page = 7
	
	$BookArt/Pages.frame = GameState.page


func prev():
	if $PrevPage.animation_disabled == false:
		GameState.page -= 1
		$PrevPage.scale = Vector2(1, 1) * 0.35
	else:
		$PrevPage.shake += 2

func next():
	if $NextPage.animation_disabled == false:
		GameState.page += 1
		$NextPage.scale = Vector2(1, 1) * 0.35
	else:
		$NextPage.shake += 2
	
