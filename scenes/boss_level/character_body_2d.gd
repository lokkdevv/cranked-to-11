extends CharacterBody2D

var go_up = false

var follow_player = true

var wait_time_attack = 4
var slap_speed = 60
var hit_ground = false


func _ready() -> void:
	pass 



func _process(_delta: float) -> void:
	
	if go_up == true:
		velocity = Vector2(-1, 3) * 20
		if position.y < -300:
			queue_free()
		return
	
	
	if follow_player == true:
		$"..".position = Vector2(Global.player_pos.x - 80 , Global.player_pos.y - randf_range(-1, 10) + 80)
	
	
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player_damage"):
		body.player_damage(1)
	


func _on_go_away_timer_timeout() -> void:
	go_up = false


func _on_attack_timer_timeout() -> void:
	$"../attack_timer".wait_time = randf_range(-1, 1) + wait_time_attack
	
	$"../AnimationPlayer".play("smack")
	await get_tree().create_timer(4.75).timeout
	follow_player = false
	await go_down()
	await get_tree().create_timer(1).timeout
	follow_player = true


func go_down():
	while hit_ground == false:
		
		velocity = Vector2(1, 0) * slap_speed
		
		await get_tree().physics_frame
