extends Area2D

signal clicked
var mouse_over: bool = false

func _ready() -> void:
	mouse_entered.connect(entered)
	mouse_exited.connect(exited)

func _process(delta: float) -> void:
	if mouse_over:
		$Sprite2D2.visible = true
	else:
		$Sprite2D2.visible = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed == false:
			emit_signal("clicked")

func entered():
	mouse_over = true

func exited():
	mouse_over = false
