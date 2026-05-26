extends Resource
class_name FossilInfo
@export var modifier_for: String
@export var amount : float
@export var texture : Texture2D
@export var description: String
@export var level:int = 0
@export var increment:float
@export var food : food_item

func get_amount() -> float:
	if level == 0:
		return 0
	return amount + snapped((increment * level),0.01)
