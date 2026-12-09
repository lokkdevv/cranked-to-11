extends Node2D

const water_drop = preload("uid://udadc3rgnpbt")
const rain_cloud = preload("uid://cda4um7cbm4d")


func _ready() -> void:
	pass
	


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"): 
		get_tree().quit() # idk if this is usefull but it is for me


func process(_delta: float) -> void:
	pass
	
	


func spawn_drops(amount, time_inbetween):
	var child_amount = 0
	
	while child_amount < amount:
		var new_drop = water_drop.instantiate()
		var where_we_dropin = Vector2(randf_range(5, 1915), -64)
		
		new_drop.global_position = where_we_dropin
		add_child(new_drop)
		
		child_amount += 1
		await get_tree().create_timer(time_inbetween + randf_range(-.1, .2)).timeout


func spawn_cloud():
		var new_cloud = rain_cloud.instantiate()
		var cool_spot = Vector2(randf_range(20, 1900), randf_range(80, 300))
		
		new_cloud.global_position = cool_spot
		add_child(new_cloud)


func _on_timer_timeout() -> void: # temperary you can get rig of this
	spawn_cloud()
