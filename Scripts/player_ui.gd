extends Control
@onready var amount: Label = %Amount

@onready var food_amount: Label = %FoodAmount


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	amount.text = "$" + str(Global.PLAYER_MONEY)
	food_amount.text = str(Global.PLAYER_FOOD)
