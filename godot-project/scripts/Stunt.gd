extends Area2D

@onready var sprite = $Sprite2D
@onready var animation_player = $AnimationPlayer

func _ready():
	animation_player.play("place")

func _on_body_entered(body):
	if body.name == "Player":
		# Optional: Boost player or something
		pass