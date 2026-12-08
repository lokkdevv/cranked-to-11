extends CharacterBody2D

@onready var cayote_timer: Timer = $cayote_timer

enum player_state {
	IDLE,
	MOVE,
	JUMP,
	SHOOT
}

var state: player_state = player_state.IDLE
var direction: float
const FRICTION: float     = 30.0
const AIR_FRICTION: float = 10.0
const ACCELERATION: float = 200.0
const GRAVITY: float      = 70.0
const FALL_GRAVITY: float = 90.0
const JUMP_FORCE: float   = -1100.0
const MAX_VELOCITY: float = 350.0

func _update(_delta: float) -> void:
	pass

func _physics_process(_delta: float) -> void:
	direction = Input.get_axis("left", "right")
	
	match state:
		player_state.IDLE:
			idle_state()
		player_state.MOVE:
			move_state()
		player_state.JUMP:
			jump_state()
		player_state.SHOOT:
			shoot_state()
	
	# TO DO: implement cayote time #
	
	move_and_slide()

func _get_gravity():
	if velocity.y < 0:
		return GRAVITY
	return FALL_GRAVITY
func _handle_gravity():
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y = JUMP_FORCE/2
	if Input.is_action_just_pressed("jump") or not cayote_timer.is_stopped():
		change_state(player_state.JUMP)
	
	if not is_on_floor():
		velocity.y += _get_gravity()

func idle_state():
	if direction != 0:
		change_state(player_state.MOVE)
	
	if velocity.x != 0 and is_on_floor():
		velocity.x = move_toward(velocity.x, 0, FRICTION)
	elif velocity.x != 0 and not is_on_floor():
		velocity.x = move_toward(velocity.x, 0, AIR_FRICTION)
	
	_handle_gravity()

func move_state():
	velocity.x = move_toward(velocity.x, direction * MAX_VELOCITY, ACCELERATION)
	
	if direction == 0:
		change_state(player_state.IDLE)
	
	_handle_gravity()

func jump_state():
	if is_on_floor():
		velocity.y = JUMP_FORCE
	
	if direction == 0:
		change_state(player_state.IDLE)
	else:
		change_state(player_state.MOVE)

func shoot_state():
	pass

func change_state(new_state: player_state):
	state = new_state
