extends StaticBody2D

const Y_MIN : int = 67
const Y_MAX : int = 292

@export var is_player_one : bool
@export var move_speed : float

@export var is_multiplayer : bool

@export var ball : Area2D
@export var follow_delay : float

func _process(delta: float) -> void:
	move_players(delta)

func move_players(delta : float):
	var action_up : String = ""
	var action_down : String = ""
	
	if is_player_one:
		action_up = "player_one_up"
		action_down = "player_one_down"
	else:
		action_up = "player_two_up"
		action_down = "player_two_down"
	
	if is_player_one or not is_player_one and Globals.is_multiplayer:
		if Input.is_action_pressed(action_up):
				position.y -= move_speed * delta
		if Input.is_action_pressed(action_down):
			position.y += move_speed * delta
	else:
		if ball == null:
			return
		
		position.y = lerp(position.y, ball.position.y, follow_delay)
	
	position.y = clamp(position.y, Y_MIN, Y_MAX)
