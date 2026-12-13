extends Node2D

const water_drop = preload("uid://udadc3rgnpbt")
const rain_cloud = preload("uid://cda4um7cbm4d")
const BOSS_LEVEL = preload("uid://cvspn3s0gs32g")

func _ready() -> void:
	pass


func process(_delta: float) -> void:
	pass
	
	


func spawn_drops(amount, time_inbetween):
	var child_amount = 0
	
	while child_amount < amount:
		var new_drop = water_drop.instantiate()
		var where_we_dropin = Vector2(randf_range(5, 16000), -1800)
		
		new_drop.global_position = where_we_dropin
		add_child(new_drop)
		
		child_amount += 1
		await get_tree().create_timer(time_inbetween + randf_range(-.1, .2)).timeout


func spawn_cloud():
		var new_cloud = rain_cloud.instantiate()
		var cool_spot = Vector2(randf_range(20, 16000), randf_range(80, 300))
		
		new_cloud.global_position = cool_spot
		add_child(new_cloud)


func _on_timer_timeout() -> void:
	spawn_drops(10, .4)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player_damage"):
		Global.game_oh.restart()
		Global.game_oh.change_stage(BOSS_LEVEL)
