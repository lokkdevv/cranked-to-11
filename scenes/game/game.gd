extends Node2D

const TUTORIAL_LEVEL = preload("uid://bj3uu5cwlkoon")
const MAIN_LEVEL = preload("uid://cnxn4is8n46xy")


@onready var player: CharacterBody2D = %player
@onready var camera: Camera2D = %camera
@onready var player_health: int = player.health

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"): 
		get_tree().quit()
	
	if event.is_action_pressed("2"):
		restart()
		var tutorial_level: Node2D = TUTORIAL_LEVEL.instantiate()
		tutorial_level.global_position = Vector2.ZERO
		add_child(tutorial_level)
	if event.is_action_pressed("3"):
		restart()
		var main_level: Node2D = MAIN_LEVEL.instantiate()
		main_level.global_position = Vector2.ZERO
		add_child(main_level)

func _process(_delta: float) -> void:
	player_health = player.health
	camera.global_position.x = player.global_position.x

func restart():
	player.global_position = Vector2.ZERO
	player.health = player.max_health
	for child in get_children():
		if child.is_in_group("stage"):
			child.queue_free()
