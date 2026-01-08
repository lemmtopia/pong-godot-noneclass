extends Sprite2D

@onready var pupil : Sprite2D = $Pupil
@onready var ball : Area2D = $"../Ball"

@export var max_offset : int = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var direction = ball.global_position - global_position
	pupil.position.x = clamp(direction.x, -max_offset, max_offset)
	pupil.position.y = clamp(direction.y, -max_offset, max_offset)
