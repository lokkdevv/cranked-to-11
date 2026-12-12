extends CharacterBody2D

var follow_player = false
var thowing = false
var throw_speed = 5
var direction

const BULLET = preload("uid://i3mlekhuvehe")

func _ready() -> void:
	pass 



func _process(_delta: float) -> void:
	
	if thowing == true:
		velocity = direction * throw_speed * _delta
		rotation =+ .01
		move_and_slide()
		
		
	
	
	if follow_player == true:
		position = Global.player_pos
		
		if Input.is_action_just_pressed("shoot"):
			follow_player = false
			var child_amount = 0
			while child_amount < 3:
				print(child_amount)
				var new_bull = BULLET.instantiate()
				
				new_bull.position = position
				
				if child_amount == 0:
					new_bull.rotation = Global.player_rotation
				elif child_amount == 1:
					new_bull.rotation = Global.player_rotation + .1
				elif child_amount == 2:
					new_bull.rotation = Global.player_rotation - .1
				
				add_child(new_bull)
				
				child_amount += 1
			
			follow_player = false
			
			direction = Vector2.from_angle(Global.player_rotation)
			thowing = true
			queue()


func queue():
	await get_tree().create_timer(2).timeout
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if thowing == true:
		return
	
	if body.has_method("player_damage"):
		follow_player = true
