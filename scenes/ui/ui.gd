extends CanvasLayer

@onready var art_timer: Timer = %"art_timer"
@onready var death_screen: Control = %death_screen
var art_index: int = 1
var art_timer_interval: int = 0.02

func _ready() -> void:
	for child in get_child(1).get_children():
		child.visible = 0

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		art_timer.start()
	
	if Input.is_action_just_pressed("jump"):
		_hide_art()

func _hide_art():
	death_screen.get_child(0).visible=0
	for i in range(art_index-1, 0, -1):
		death_screen.get_child(i).visible=0
		await get_tree().create_timer(art_timer_interval).timeout
	art_index=1

func _on_art_timer_timeout() -> void:
	if art_index == 28:
		death_screen.get_child(0).visible=1
		art_timer.stop()
		return
	death_screen.get_child(art_index).visible=1
	art_index+=1
