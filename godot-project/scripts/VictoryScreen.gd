extends Control

@onready var message_label = $VBoxContainer/MessageLabel
@onready var score_label = $VBoxContainer/ScoreLabel
@onready var buzz_label = $VBoxContainer/BuzzLabel
@onready var restart_button = $VBoxContainer/RestartButton
@onready var main_menu_button = $VBoxContainer/MainMenuButton
@onready var close_button = $VBoxContainer/CloseButton

func _ready():
	message_label.text = "Marketing Campaign Successful!"
	score_label.text = "Final Score: %d" % Global.score
	buzz_label.text = "Buzz Points: %d" % Global.buzz_points
	restart_button.pressed.connect(_on_restart_pressed)
	main_menu_button.pressed.connect(_on_main_menu_pressed)
	close_button.pressed.connect(_on_close_pressed)

func _on_restart_pressed():
	Global.reset_game()
	get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_main_menu_pressed():
	Global.reset_game()
	get_tree().change_scene_to_file("res://scenes/StartScreen.tscn")

func _on_close_pressed():
	get_tree().quit()