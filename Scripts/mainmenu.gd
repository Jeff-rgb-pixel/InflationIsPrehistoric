extends CanvasLayer
var ALL_FOSSILS = load("res://resources/Fossils/AllFossils.tres")
var BASE_PLAYER_STATS = load("res://resources/BasePlayerStats.tres")
var ALL_FOODS = load("res://resources/ALL_FOODS.tres")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.PLAYER_FOOD = 0.0
	Global.Inflation_rate = 0
	Global.Day = 1
	Global.foodLevel = 1
	Global.reset_all()
	Global.save_all()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	Maintransition.handle_transition("res://Scenes/supermarket.tscn")
