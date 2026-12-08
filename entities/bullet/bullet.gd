extends Area2D


const SPEED: float = 300.0


func _ready() -> void:
	pass

func _process(delta: float) -> void:
	position.x += cos(rotation) * SPEED * delta
	position.y += sin(rotation) * SPEED * delta


func _on_despawn_timer_timeout() -> void:
	queue_free()
