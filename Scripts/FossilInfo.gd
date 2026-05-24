extends Resource
class_name FossilInfo
@export var modifier_for: String
@export var amount : float
@export var texture : Texture2D
@export var description: String
@export var level:int = 0
@export var increment:float

func get_amount() -> float:
	return amount + (increment * level)
