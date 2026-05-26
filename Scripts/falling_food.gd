extends Node2D
const food_gravity = 10
var target_rotation
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rotation = deg_to_rad(randf())
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y+=food_gravity
	rotation += deg_to_rad(1)

func big_food():
	pass
