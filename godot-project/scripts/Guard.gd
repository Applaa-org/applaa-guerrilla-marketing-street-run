extends CharacterBody2D

const SPEED: float = 150.0
var direction: int = 1  # 1 for right, -1 for left

@onready var sprite = $Sprite2D
@onready var collision_shape = $CollisionShape2D
@onready var detection_area = $DetectionArea

func _physics_process(_delta):
	velocity.x = direction * SPEED
	move_and_slide()

	# Simple patrol: change direction at edges (assume walls or timers)
	if is_on_wall():
		direction *= -1
		sprite.flip_h = direction < 0

func _on_detection_area_body_entered(body):
	if body.name == "Player":
		# Trigger defeat
		get_parent()._on_player_caught()