extends Area2D


const SPEED: float = 300.0

@export var pierce = 0
@export var damage = 1

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	position.x += cos(rotation) * SPEED * delta
	position.y += sin(rotation) * SPEED * delta


func _on_despawn_timer_timeout() -> void:
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	
	if "player" in body.name:
		return
	
	if body.has_method("take_damage"):
		
		body.take_damage(damage)
		if pierce <= 0:
			queue_free()
		pierce -= 1
		
	else:
		queue_free()
	
	
