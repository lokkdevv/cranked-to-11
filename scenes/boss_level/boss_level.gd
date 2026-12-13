extends Node2D


# TO FIX
# The boss doesnt take damage for some reason !!!!!!!


@onready var label: Label = $health

@onready var rest_timer: Timer = $round_1/rest_timer
@onready var spawn_interval: Timer = $round_1/spawn_interval

const FIRE_BALL = preload("uid://5uoh7fm0a8gy")

var boss_health: float = 200.0
var round_1_health: float = boss_health/2
var round_2_health: float = boss_health/3
var round_3_health: float = boss_health/4

var rest: int = 0
var spawn_ball: int = 0
var balls_spawned: int = 0

func _ready() -> void:
	pass
	await get_tree().create_timer(.5).timeout
	$AudioStreamPlayer2D.play()
	$RichTextLabel.hide()


func _process(_delta: float) -> void:
	label.text = str(boss_health)
	
	if boss_health >= round_1_health:
		_round_1()
	elif boss_health >= round_2_health:
		_round_2()
	elif boss_health >= round_3_health:
		_round_3()
	
	if Global.hiden_blue_fire_patforms == true:
		$Node2D.hide()
	else:
		$Node2D.show()
	
	
	if Global.boss_is_down == true:
		$round_1/spawn_interval.stop()
		$RichTextLabel.show()
	
	

func _round_1():
	if not spawn_ball or rest:
		return
	balls_spawned += 1
	var fire_ball: Area2D = FIRE_BALL.instantiate()
	add_child(fire_ball)
	fire_ball.global_position = Vector2(470, -64)
	spawn_ball = 0
	spawn_interval.start()
	if balls_spawned >= 3:
		balls_spawned = 0
		rest = 1
		rest_timer.start()

func _round_2():
	pass

func _round_3():
	pass

func take_damage(damage):
	boss_health -= damage

func _on_rest_timer_timeout() -> void:
	rest = 0

func _on_spawn_interval_timeout() -> void:
	spawn_ball = 1


func _on_audio_stream_player_2d_finished() -> void:
	$AudioStreamPlayer2D.play()
