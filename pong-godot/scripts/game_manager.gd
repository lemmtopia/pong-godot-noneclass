extends Node2D

var points_p1 : int = 0
var points_p2 : int = 0

@onready var score_p1_label : Label = $"../UI/Control/ScoreP1Label"
@onready var score_p2_label : Label = $"../UI/Control/ScoreP2Label"

func _on_goal_p_1_area_entered(area: Area2D) -> void:
	points_p2 += 1
	score_p2_label.text = str(points_p2)
	
	if points_p2 >= 3:
		get_tree().change_scene_to_file("res://scenes/victory_player_2.tscn")

func _on_goal_p_2_area_entered(area: Area2D) -> void:
	points_p1 += 1
	score_p1_label.text = str(points_p1)
	
	if points_p1 >= 3:
		get_tree().change_scene_to_file("res://scenes/victory_player_1.tscn")
