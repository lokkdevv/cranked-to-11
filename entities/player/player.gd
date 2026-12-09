extends CharacterBody2D

@onready var cayote_timer: Timer = $cayote_timer
@onready var bullet_scene: PackedScene = preload("res://entities/bullet/bullet.tscn")

@export var max_health = 5
var health = max_health

enum player_state {
	IDLE,
	MOVE,
	JUMP
}

var state: player_state = player_state.IDLE
var was_on_ground: bool
var direction: float
var pointing: Vector2

const JUMP_BUFFER_TIMER: float = 0.1
const FRICTION: float     = 30.0
const AIR_FRICTION: float = 10.0
const ACCELERATION: float = 200.0
const GRAVITY: float      = 3000.0
const FALL_GRAVITY: float = 3500.0
const JUMP_FORCE: float   = -900.0
const MAX_VELOCITY: float = 350.0

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("shoot"):
		shoot()

func _physics_process(delta: float) -> void:
	direction = Input.get_axis("left", "right")
	pointing = Vector2(direction, Input.get_axis("up", "down"))
	
	match state:
		player_state.IDLE:
			idle_state(delta)
		player_state.MOVE:
			move_state(delta)
		player_state.JUMP:
			jump_state(delta)

	was_on_ground = is_on_floor()
	move_and_slide()
	if is_on_floor() and not was_on_ground:
		cayote_timer.start()


func _get_gravity():
	if velocity.y < 0:
		return GRAVITY
	return FALL_GRAVITY
func _handle_gravity(delta: float):
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y /= 2
	if Input.is_action_just_pressed("jump") and not is_on_floor():
		if is_on_floor():
			change_state(player_state.JUMP)
		await get_tree().create_timer(JUMP_BUFFER_TIMER).timeout
		if is_on_floor():
			change_state(player_state.JUMP)
	if Input.is_action_just_pressed("jump") and (is_on_floor() or not cayote_timer.is_stopped()):
		change_state(player_state.JUMP)
	
	if not is_on_floor():
		velocity.y += _get_gravity() * delta

func idle_state(delta: float):
	if direction != 0:
		change_state(player_state.MOVE)
	
	if velocity.x != 0 and is_on_floor():
		velocity.x = move_toward(velocity.x, 0, FRICTION)
	elif velocity.x != 0 and not is_on_floor():
		velocity.x = move_toward(velocity.x, 0, AIR_FRICTION)
	
	_handle_gravity(delta)

func move_state(delta: float):
	velocity.x = move_toward(velocity.x, direction * MAX_VELOCITY, ACCELERATION)
	
	if direction == 0:
		change_state(player_state.IDLE)
	
	_handle_gravity(delta)

func jump_state(_delta: float):
	velocity.y = JUMP_FORCE
	
	if direction == 0:
		change_state(player_state.IDLE)
	else:
		change_state(player_state.MOVE)


## TO DO: Implement shooting
func shoot():
	var bullet: Area2D = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet)
	bullet.global_position = global_position
	pointing = pointing.normalized()
	bullet.rotation = asin(pointing.y)

func change_state(new_state: player_state):
	state = new_state


func take_damage(damage):
	
	health -= damage
	
	if health <= 0:
		queue_free()
