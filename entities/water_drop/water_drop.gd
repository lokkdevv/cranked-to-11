extends RigidBody2D

@export var max_health = 2
var health = max_health


func _ready() -> void:
	pass
	show_behind_parent = true


var can_splat = false
func _process(_delta: float) -> void:
	pass
	
	#if linear_velocity.y < 3 and can_splat == true:
		#hit_floor()


func hit_floor():
	$Node2D/AnimatedSprite2D.play("splat")
	await get_tree().create_timer(.3).timeout
	queue_free()


func take_damage(damage):
	
	
	health -= damage
	$Node2D.scale -= Vector2(.03, .03)
	
	
	if health <= 0:
		$Node2D/AnimatedSprite2D.play("splat")
		set_deferred("freeze", true)
		$CollisionShape2D.set_deferred("disabled", true)
		await get_tree().create_timer(.3).timeout
		queue_free()


func _on_timer_timeout() -> void:
	can_splat = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	
	if body.has_method("player_damage"):
		body.player_damage(1)


func _on_timer_2_timeout() -> void:
	queue_free()
