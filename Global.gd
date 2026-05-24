extends Node
@export var PLAYER_MONEY:float
@export var PLAYER_FOOD:float
@export var FOSSILS:Array[FossilInfo]
@export var FOOD_NEEDED = 25
@export var Day = 1
func increase_food_needed():
	Day += 1
	FOOD_NEEDED = snapped((FOOD_NEEDED * Day * randf_range(0.5,1.5)),0.01)
