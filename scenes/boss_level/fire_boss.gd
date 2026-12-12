extends CharacterBody2D


var how_long_is_a_beam = 3
var doing_inportant_thing = false

var boss_level = 1


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"): 
		get_tree().quit() # idk if this is usefull but it is for me


@export var max_health = 40
var health = max_health


func _ready() -> void:
	$Area2D/miku_miku_beammm.disabled = true
	attacks()

func attacks():
	while health > 0:
		
		await get_tree().create_timer(randf_range(4, 7) - boss_level).timeout
		
		var random = randi_range(1, 5)
		
		if random <= 3:
			if boss_level > 1 and random == 1:
				beam_attack()
			else:
				little_demons()
		
		if random >= 4:
			spatulla_go()
		
		
	

func _physics_process(_delta: float) -> void:
	
	if health < max_health / 2:
		boss_level = 2
	
	if health < max_health / 3:
		boss_level = 3 
	



func beam_attack():
	if doing_inportant_thing == true:
		return
	
	doing_inportant_thing = true
	
	$face_animation.play("blue fire OOOO face")
	await get_tree().create_timer(8.5).timeout
	$Area2D/miku_miku_beammm.disabled = false
	
	await get_tree().create_timer(how_long_is_a_beam).timeout
	
	$face_animation.play("default")
	$Area2D/miku_miku_beammm.disabled = true
	
	doing_inportant_thing = false


func little_demons():
	pass


func spatulla_go():
	pass


func take_damage(damage):
	
	health -= damage
	
	#$".".scale -= Vector2(.01, .01)
	$".".position += Vector2(0, 7)
	
	if health <= 0:
		queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player_damage"):
		body.player_damage(1)
	
