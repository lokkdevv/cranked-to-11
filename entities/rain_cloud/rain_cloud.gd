extends CharacterBody2D

const water_drop = preload("uid://udadc3rgnpbt")

@export var time_inbetween_drops = 4

@export var health_points = 5


func _ready() -> void:
	random_rain_pls()


func _process(_delta: float) -> void:
	pass
	



func random_rain_pls():
	
	while not is_queued_for_deletion():
		var new_drop = water_drop.instantiate()
		var where_we_dropin = position + Vector2(randf_range(-20, 20), 0)
		
		new_drop.position = where_we_dropin
		$"..".add_child(new_drop)
		
		await get_tree().create_timer(randf_range(-1, 1) + time_inbetween_drops).timeout


func take_damage(damage):
	
	health_points -= damage
	$AnimatedSprite2D.scale -= Vector2(.02, .02)
	
	if health_points <= 0:
		queue_free()
