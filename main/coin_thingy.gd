extends Sprite2D

const EXPLOSION = preload("uid://cd4d06o1dgqib")
var mouse_over = false
var taken: bool = false
var shake: float = 0
var normal_pos: Vector2 = position

func _ready() -> void:
	$Area2D.mouse_entered.connect(entered)
	$Area2D.mouse_exited.connect(exited)
	$Area2D.clicked.connect(clicked)

func _process(delta: float) -> void:
	$Sprite2D.visible = taken
	if taken:
		position = normal_pos
		modulate.a = 0.5
	else:
		position = normal_pos + Vector2(randf_range(-shake, shake), randf_range(-shake, shake))
		modulate.a = 1
	shake *= 0.92
	if shake > 5 and not taken:
		GameState.total_coins += 1
		taken = true
		var explosion = EXPLOSION.instantiate()
		explosion.position = position
		explosion.position += transform.x * 30
		GameState.camera.shake += 10
		#GameState.camera.zoom = Vector2(0.9, 0.9)
		add_sibling(explosion)

func entered():
	mouse_over = true

func exited():
	mouse_over = false

func clicked():
	if mouse_over:
		shake += 3
	
