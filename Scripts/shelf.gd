extends Node2D
@onready var shelf_sprite: Sprite2D = %ShelfSprite
@onready var price_panel: ColorRect = $PricePanel
@onready var price_label: Label = $PricePanel/PriceLabel
@onready var spawns: Node2D = $GetPlayer/Spawns
@onready var food_display: Sprite2D = $ShelfDisplay/FoodDisplay
@onready var shelf_display: Sprite2D = $ShelfDisplay
@export var spawn_chance: float = 0.3  # 30% chance, adjustable later
#differentskins for shelf determine whats in it
var shelves = [preload("uid://dqj57blqf3iom"),preload("uid://briuuy8rmvhtr")]
@export var foods = Global.ALL_FOODS.Foods
var random_number : int
var probability_num :float
var taken = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	probability_num = randf()
	if  probability_num<spawn_chance:
		shelf_display.visible = true
		random_number = randi_range(0,len(foods)-1)
		food_display.texture = foods[random_number].texture
		var available_spawns = spawns.get_children()
		available_spawns.shuffle()
		for i in range(randi_range(2,6)):
			var spawn = available_spawns[i]
			spawn.position.x += randi_range(-5,5)
			var sprite = spawn.get_child(0) as Sprite2D
			sprite.texture = foods[random_number].texture
	else: 
		random_number = 0
		
		
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if probability_num<spawn_chance:
		price_panel.visible = true
		price_label.text = "$" + str(foods[random_number].FoodPrice)
		
		
		


func _on_get_player_body_entered(body: Node2D) -> void:
	if body.has_method("player")and probability_num<spawn_chance and !taken:
		if Global.PLAYER_MONEY < foods[random_number].FoodPrice:
			return
		taken = true
		set_process(false)
		price_panel.visible = false
		body.add_food(foods[random_number])
		Global.PLAYER_MONEY -= foods[random_number].FoodPrice
		price_panel.visible = false
		spawns.visible = false
		random_number = 0
		Global.save_all()
