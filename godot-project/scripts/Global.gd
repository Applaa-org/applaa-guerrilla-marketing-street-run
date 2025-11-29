extends Node

var score: int = 0
var budget: int = 1000
var buzz_points: int = 0
var unlocked_stunts: Array = ["StreetArt"]  # Start with basic stunt unlocked

func add_score(points: int):
	score += points

func add_buzz_points(points: int):
	buzz_points += points
	# Unlock new stunts based on buzz points
	if buzz_points >= 200 and not "FlashMob" in unlocked_stunts:
		unlocked_stunts.append("FlashMob")
	if buzz_points >= 500 and not "PopUpBooth" in unlocked_stunts:
		unlocked_stunts.append("PopUpBooth")

func spend_budget(amount: int) -> bool:
	if budget >= amount:
		budget -= amount
		return true
	return false

func reset_game():
	score = 0
	budget = 1000
	buzz_points = 0
	unlocked_stunts = ["StreetArt"]