extends Area2D


const SPEED: float = 300.0
const DAMAGE: int = 1

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	position.x -= SPEED * delta


func _on_despawn_timer_timeout() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("player_damage"):
		body.player_damage(DAMAGE)
