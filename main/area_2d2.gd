extends Area2D

var mouse_over: bool = false

func _ready() -> void:
	mouse_entered.connect(entered)
	mouse_exited.connect(exited)

func _process(delta: float) -> void:
	if mouse_over:
		$Sprite2D2.visible = true
	else:
		$Sprite2D2.visible = false

func entered():
	mouse_over = true

func exited():
	mouse_over = false
