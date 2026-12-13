extends CharacterBody2D

const NEW_SPATULA = preload("uid://dodcijwfcdon1")

const SPATULLA = preload("uid://4rsmuk8fn0c0")
const water_drop = preload("uid://udadc3rgnpbt")

var how_long_is_a_beam = 3
var doing_inportant_thing = false

var boss_level = 1
var attack_inbetween = 4

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"): 
		get_tree().quit() # idk if this is usefull but it is for me


@export var max_health = 70
var health = max_health


func _ready() -> void:
	$Area2D/miku_miku_beammm.disabled = true
	attacks()

func attacks():
	while health > 0:
		
		await get_tree().create_timer(randf_range(2, 4)+ attack_inbetween - boss_level).timeout
		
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
	Global.hiden_blue_fire_patforms = false
	
	$face_animation.play("blue fire OOOO face")
	await get_tree().create_timer(8.5).timeout
	$Area2D/miku_miku_beammm.disabled = false
	
	await get_tree().create_timer(how_long_is_a_beam).timeout
	
	$face_animation.play("default")
	$Area2D/miku_miku_beammm.disabled = true
	
	Global.hiden_blue_fire_patforms = true
	doing_inportant_thing = false


func little_demons():
	if doing_inportant_thing == true:
		return
	
	$face_animation.play("ooo face")
	spawn_drops(5, .5)
	await get_tree().create_timer(3).timeout
	$face_animation.play("default")


func spawn_drops(amount, time_inbetween):
	var child_amount = 0
	
	while child_amount < amount:
		var new_drop = water_drop.instantiate()
		var where_we_dropin = Vector2(randf_range(-2000, 300), -840)
		
		new_drop.global_position = where_we_dropin
		add_child(new_drop)
		
		child_amount += 1
		await get_tree().create_timer(time_inbetween + randf_range(-.1, .2)).timeout

var spat_in_play = false
func spatulla_go():
	if spat_in_play == true:
		return
	
	spat_in_play = true
	
	var spat = NEW_SPATULA.instantiate()
	
	add_child(spat)
	
	spat.position = Vector2(-600, -500)
	await  get_tree().create_timer(3).timeout
	spat.position = Vector2(-1000, -500)
	await  get_tree().create_timer(3).timeout
	spat.position = Vector2(-1500, -500)
	await  get_tree().create_timer(3).timeout
	
	spat_in_play = false
	spat.queue_free()


func take_damage(damage):
	
	health -= damage
	
	#$".".scale -= Vector2(.01, .01)
	#$".".position += Vector2(0, 7)
	
	if health <= 0:
		Global.boss_is_down = true
		queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player_damage"):
		body.player_damage(1)
	
