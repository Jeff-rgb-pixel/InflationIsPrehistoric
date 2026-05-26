extends Resource
class_name food_item
@export var Name : String
@export var texture : Texture2D
#Later I can implement fossil logic here 
@export var FoodAmount : float
@export var FoodPrice : float
@export var level : int = 0


func get_amount() -> float:
	return FoodAmount * (level+1)
	
