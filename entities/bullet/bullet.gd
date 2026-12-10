extends Area2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const SPEED: float = 800.0

@export var pierce = 0
@export var damage = 1

func _ready() -> void:
	animated_sprite_2d.play("default")

func _process(delta: float) -> void:
	position += Vector2(SPEED, 0).rotated(rotation) * delta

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
	
	
