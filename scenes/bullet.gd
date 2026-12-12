extends CharacterBody2D

var speed = 5


func _ready() -> void:
	pass



func _process(delta: float) -> void:
	print(rotation)
	var direction = Vector2.from_angle(rotation)
	velocity = direction * speed * delta
	
	move_and_slide()


func _on_timer_timeout() -> void:
	queue_free()

func this_is_a_bullet():
	pass
