extends Control

@onready var title_label = $VBoxContainer/TitleLabel
@onready var instructions_label = $VBoxContainer/InstructionsLabel
@onready var start_button = $VBoxContainer/StartButton
@onready var close_button = $VBoxContainer/CloseButton

func _ready():
	title_label.text = "Guerrilla Marketing Street Run"
	instructions_label.text = "Controls:\nW/A/S/D: Move\nSpacebar: Jump\nLeft Mouse: Place Stunt\nESC: Pause\n\nAvoid guards, manage budget, earn Buzz Points to unlock tools!"
	start_button.pressed.connect(_on_start_pressed)
	close_button.pressed.connect(_on_close_pressed)

func _on_start_pressed():
	Global.reset_game()
	get_tree().change_scene_to_file("res://scenes/Main.tscn")

func _on_close_pressed():
	get_tree().quit()