extends CharacterBody2D

const SPEED: float = 250.0
const JUMP_VELOCITY: float = -400.0
var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var sprite = $Sprite2D
@onready var collision_shape = $CollisionShape2D

var selected_stunt: String = "StreetArt"

func _physics_process(delta: float):
	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Movement
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		sprite.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Place stunt on left mouse click
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		place_stunt()

	move_and_slide()

func place_stunt():
	var stunt_scene = load("res://scenes/" + selected_stunt + ".tscn")
	if stunt_scene and Global.spend_budget(get_stunt_cost(selected_stunt)):
		var stunt = stunt_scene.instantiate()
		stunt.position = get_global_mouse_position()
		get_parent().add_child(stunt)
		Global.add_buzz_points(get_stunt_value(selected_stunt))
		Global.add_score(get_stunt_value(selected_stunt))

func get_stunt_cost(stunt_name: String) -> int:
	match stunt_name:
		"StreetArt": return 100
		"FlashMob": return 200
		"PopUpBooth": return 300
	return 0

func get_stunt_value(stunt_name: String) -> int:
	match stunt_name:
		"StreetArt": return 50
		"FlashMob": return 100
		"PopUpBooth": return 150
	return 0

func _on_area_entered(area):
	if area.is_in_group("guard"):
		get_parent()._on_player_caught()
	if area.is_in_group("goal"):
		get_parent()._on_goal_reached()