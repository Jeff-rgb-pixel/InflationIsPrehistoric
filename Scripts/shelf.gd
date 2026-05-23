extends Node2D
@onready var shelf_sprite: Sprite2D = %ShelfSprite
@onready var price_panel: ColorRect = $PricePanel
@onready var price_label: Label = $PricePanel/PriceLabel
@onready var spawns: Node2D = $GetPlayer/Spawns

#differentskins for shelf determine whats in it
var shelves = [preload("uid://dqj57blqf3iom"),preload("uid://briuuy8rmvhtr")]
@export var foods : Array[food_item] = [null,preload("uid://brumv1ip7jfsi"),preload("uid://bvs4jtxp38ra3"),preload("uid://dp35jebyx0orb"),preload("uid://cac76ipyqllde"),preload("uid://cj2wv2r701mb5")]
var random_number : int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	random_number = randi_range(0,len(foods)-1)
	if random_number != 0:
		var available_spawns = spawns.get_children()
		available_spawns.shuffle()
		for i in range(randi_range(2,6)):
			var spawn = available_spawns[i]
			spawn.position.x += randi_range(-5,5)
			var sprite = spawn.get_child(0) as Sprite2D
			sprite.texture = foods[random_number].texture
		
		
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if random_number!=0:
		price_panel.visible = true
		price_label.text = "$" + str(foods[random_number].FoodPrice)
		
		
		


func _on_get_player_body_entered(body: Node2D) -> void:
	if body.has_method("player")and random_number!=0:
		if Global.PLAYER_MONEY < foods[random_number].FoodPrice:
			return
		body.add_food(foods[random_number])
		Global.PLAYER_MONEY -= foods[random_number].FoodPrice
		price_panel.visible = false
		spawns.visible = false
		random_number = 0
