extends CollisionShape2D

var radius: float = 149.27

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	shape.radius = radius
	radius -= delta * 40
