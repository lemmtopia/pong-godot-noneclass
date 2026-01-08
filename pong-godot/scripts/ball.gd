extends Area2D

const Y_MIN = 23
const Y_MAX = 337

@export var move_speed : float = 300
var initial_position : Vector2
var new_direction : Vector2
var rotation_direction : float
var can_move = false

func _ready():
	pass

func _process(delta: float) -> void:
	if can_move:
		ball_movement(delta)
		ball_rotation(delta)

func chooose_ball_direction():
	initial_position = Vector2(320, 180)
	position = initial_position
	
	var angle : float = rad_to_deg(randf_range(-45, 45))
	
	var direction_multiplier : float = [-1, 1].pick_random()
	new_direction = Vector2.from_angle(angle)
	new_direction.x *= direction_multiplier
	new_direction = new_direction.normalized()
	
	rotation_direction = [-1, 1].pick_random()

func ball_movement(delta : float):
	position += new_direction * move_speed * delta
	
	if position.y < Y_MIN or position.y > Y_MAX:
		new_direction.y *= -1
		$BoingSound.play()

func ball_rotation(delta : float):
	var rotation_speed = 200
	rotation_degrees += rotation_speed * rotation_direction * delta

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("players"):
		new_direction.x *= -1
		$BoingSound.play()

func _on_area_entered(area: Area2D) -> void:
	position = initial_position
	can_move = false
	$Timer.start()

func _on_timer_timeout() -> void:
	chooose_ball_direction()
	can_move = true
