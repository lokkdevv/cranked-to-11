extends Node2D

const MAIN_MENU      = preload("uid://bigqk6f80mpv0")
const TUTORIAL_LEVEL = preload("uid://bj3uu5cwlkoon")
const MAIN_LEVEL     = preload("uid://cnxn4is8n46xy")
const BOSS_LEVEL     = preload("uid://cvspn3s0gs32g")

@onready var ui: CanvasLayer = %ui
@onready var player: CharacterBody2D = %player
@onready var camera: Camera2D = %camera
@onready var player_health: int = player.health

var camera_shake_strength: float = 5.0
var camera_shake_duration: float = 0.2

var current_stage = TUTORIAL_LEVEL

func _ready() -> void:
	
	$player/AudioStreamPlayer2D.play()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"): 
		get_tree().quit()
	
	if event.is_action_pressed("1"):
		pass
		#restart()
		#change_stage(MAIN_MENU)
	elif event.is_action_pressed("2"):
		pass
		#restart()
		#change_stage(TUTORIAL_LEVEL)
		#$player/AudioStreamPlayer2D.play()
	elif event.is_action_pressed("3"):
		if current_stage == TUTORIAL_LEVEL:
			restart()
			change_stage(MAIN_LEVEL)
		
	elif event.is_action_pressed("u"):
		pass
		restart()
		change_stage(BOSS_LEVEL)



func _process(_delta: float) -> void:
	Global.game_oh = self
	
	if current_stage == BOSS_LEVEL:
		$player/AudioStreamPlayer2D.stop()
	
	
	if current_stage == MAIN_MENU:
		return
		player_health = player.health
	if current_stage != BOSS_LEVEL:
		camera.global_position.x = player.global_position.x
	else:
		camera.global_position.x = 0

func restart():
	player.global_position = Vector2(0, -150)
	player.health = player.max_health
	for child in get_children():
		if child.is_in_group("stage"):
			child.queue_free()

func change_stage(new_stage):
	if new_stage == MAIN_MENU:
		player.visible = false
		camera.visible = false
		ui.visible = false
	else:
		player.visible = true
		camera.visible = true
		ui.visible = true
	
	var stage = new_stage.instantiate()
	stage.global_position = Vector2.ZERO
	add_child(stage)
	current_stage = new_stage


func shake_camera():
	var tween = create_tween()
	tween.tween_method(
		func(value): camera.offset = Vector2(
			randf_range(-value, value),
			randf_range(-value, value)
			),
		camera_shake_strength,
		0.0,
		camera_shake_duration
	)


func _on_audio_stream_player_2d_finished() -> void:
	$player/AudioStreamPlayer2D.play()
