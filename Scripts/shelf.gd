extends Node2D
@onready var shelf_sprite: Sprite2D = %ShelfSprite
@onready var price_panel: ColorRect = $PricePanel
@onready var price_label: Label = $PricePanel/PriceLabel

#differentskins for shelf determine whats in it
var shelves = [preload("uid://dqj57blqf3iom"),preload("uid://briuuy8rmvhtr")]
var foods : Array[food_item] = [null,preload("uid://brumv1ip7jfsi")]
var random_number : int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	random_number = randi_range(0,len(shelves)-1)
	shelf_sprite.texture = shelves[random_number]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	shelf_sprite.texture = shelves[random_number]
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
		random_number = 0
