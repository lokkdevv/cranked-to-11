extends CanvasLayer

@onready var animation_player: AnimationPlayer = %AnimationPlayer

@onready var vignete: TextureRect = $ui/vignete
#@onready var health: HBoxContainer = $ui/health
@onready var death_screen: Control = %death_screen
var art_timer_interval: float = 0.03

var oldo_hp = 3


var old_player_health: int 
var health_check_interval: float = 0.1
var health_check_timer: float

func _ready() -> void:
	for child in death_screen.get_children():
		child.visible = 0
	


func _process(_delta: float) -> void:
	#health_check_timer += delta
	#if health_check_timer >= health_check_interval:
		#health_check_timer = 0.0
		#var current_health = Global.player_health
		#if old_player_health > current_health:
			#animation_player.play("take_damage")
		#old_player_health = current_health
	
	if oldo_hp > Global.player_health:
		%AnimationPlayer.play("take_damage")
		oldo_hp -= 1
	
	
	if Global.player_health == 3:
		$ui/health/full_heart_2.show()
		$ui/health/full_heart_1.show()
	if Global.player_health == 2:
		$ui/health/full_heart_2.hide()
		$ui/health/full_heart_1.show()
	elif Global.player_health == 1:
		$ui/health/full_heart_2.hide()
		$ui/health/full_heart_1.hide()
	elif Global.player_health == 0:
		await show_art()
		
		await get_tree().create_timer(1.5).timeout
		get_tree().reload_current_scene()
	
	
	if Global.player_health <= 1:
		_blood_screen()
	
	
	#for bar in health.get_children():
		#bar.visible = false
	#health.get_child(Global.player_health).visible = true
	#health.get_child(Global.player_health).visible = true
	
	if Input.is_action_just_pressed("shoot"):
		#_normal_screen()
		pass
		#show_art()
	
	if Input.is_action_just_pressed("jump"):
		#_blood_screen()
		_hide_art()

func _normal_screen():
	vignete.modulate = Color(0.0, 0.0, 0.0, 32.0/255.0)

func _blood_screen():
	vignete.modulate = Color(1.0, 0.0, 0.0, 32.0/255.0)

func show_art():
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
