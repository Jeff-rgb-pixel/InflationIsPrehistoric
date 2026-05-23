extends Node2D
@export var player_stats : VelocorapterStats = preload("res://resources/BasePlayerStats.tres")
var is_clicking = false
var shaking = false
@onready var bag: Sprite2D = %Bag
@onready var spawnpoint: Marker2D = $Bag/Spawnpoint
var FALLING_FOOD = preload("res://Scenes/falling_food.tscn")
var scale_adjust = 0.3
var time_between_food
var cooldown = false
var foods:int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	time_between_food = 10/len(player_stats.ITEMS)
	if time_between_food<0.3:
		time_between_food = 0.4
	foods = len(player_stats.ITEMS)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_clicking:
		drop_food()
		bag.position = lerp(bag.position, get_local_mouse_position(), 3*delta)
		bag.position.y = clamp(bag.position.y,-80,150)
			
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		is_clicking = true
	if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		is_clicking = false
		
	if foods<=0:
		Maintransition.handle_transition("res://Scenes/supermarket.tscn")
func drop_food():
	if cooldown or player_stats.ITEMS.is_empty():
		return
	cooldown = true
	var new_food = FALLING_FOOD.instantiate()
	var sprite = new_food.get_child(0) as Sprite2D
	sprite.texture = player_stats.ITEMS[0].texture
	add_child(new_food)
	new_food.global_position = spawnpoint.global_position
	print("added: ",player_stats.ITEMS[0].Name)
	player_stats.ITEMS.remove_at(0)
	ResourceSaver.save(player_stats,"res://resources/BasePlayerStats.tres")
	await get_tree().create_timer(time_between_food).timeout
	cooldown = false
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("big_food"):
		body.free()
		foods-=1


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "FallingFood":
		var node = area.get_parent()
		node.queue_free()
		foods-=1
