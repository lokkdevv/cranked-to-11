extends CanvasLayer

@onready var death_screen: Control = %death_screen
var art_timer_interval: float = 0.01

func _ready() -> void:
	for child in death_screen.get_children():
		child.visible = 0

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		_show_art()
	
	if Input.is_action_just_pressed("jump"):
		_hide_art()

func _show_art():
	for child in death_screen.get_children():
		if not child.visible==false:
			return
	for i in range(1, death_screen.get_child_count(), 1):
		death_screen.get_child(i).visible=1
		await get_tree().create_timer(art_timer_interval).timeout
	death_screen.get_child(0).visible=1

func _hide_art():
	for child in death_screen.get_children():
		if not child.visible==true:
			return
	death_screen.get_child(0).visible=0
	for i in range(death_screen.get_child_count()-1, 0, -1):
		death_screen.get_child(i).visible=0
		await get_tree().create_timer(art_timer_interval).timeout
