extends Node2D

@onready var player = $Player
@onready var score_label = $UI/ScoreLabel
@onready var budget_label = $UI/BudgetLabel
@onready var buzz_label = $UI/BuzzLabel
@onready var goal = $Goal

func _ready():
	update_ui()

func _process(_delta):
	update_ui()

func update_ui():
	score_label.text = "Score: %d" % Global.score
	budget_label.text = "Budget: %d" % Global.budget
	buzz_label.text = "Buzz Points: %d" % Global.buzz_points

func _on_goal_reached():
	get_tree().change_scene_to_file("res://scenes/VictoryScreen.tscn")

func _on_player_caught():
	get_tree().change_scene_to_file("res://scenes/DefeatScreen.tscn")

func _on_budget_depleted():
	get_tree().change_scene_to_file("res://scenes/DefeatScreen.tscn")