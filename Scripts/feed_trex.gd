extends Node2D
@export var player_stats = Global.BASE_PLAYER_STATS
var is_clicking = false
var shaking = false
@onready var bag: Sprite2D = %Bag
@onready var spawnpoint: Marker2D = $Bag/Spawnpoint
@onready var food_needed: Label = %Food_Needed
@onready var leftover: Label = %Leftover
@onready var food_enter: AudioStreamPlayer2D = $FoodEnter
@onready var bag_audio: AudioStreamPlayer2D = $BagAudio
@onready var burp: AudioStreamPlayer2D = $Burp
var burpplayed = false
var FALLING_FOOD = preload("res://Scenes/falling_food.tscn")
var food_total : float
var leftover_food : float
var scale_adjust = 0.3
var time_between_food
var cooldown = false
var foods:int
var starting_pitch = 0.6
var WIN = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	food_total = Global.FOOD_NEEDED
	leftover_food = 0
	if len(player_stats.ITEMS)==0:
		#make this go to the game over scene
		Maintransition.handle_transition("res://Scenes/supermarket.tscn")
		return
	time_between_food = 4/len(player_stats.ITEMS)
	if time_between_food<0.1:
		time_between_food = 0.1
	foods = len(player_stats.ITEMS)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	food_needed.text = "Food Needed: " + str(food_total)
	leftover.text = "Leftover: " + str(leftover_food)
	if is_clicking:
		drop_food()
		bag.position = lerp(bag.position, get_local_mouse_position(), 3*delta)
		bag.position.y = clamp(bag.position.y,-80,150)
			
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		is_clicking = true
		bag_audio.play()
	if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		is_clicking = false
		bag_audio.play()
		
	if foods<=0:
		if food_total<=0:
			Global.PLAYER_FOOD = leftover_food
			if !burpplayed:
				burpplayed = true
				burp.play()
			if Global.Day >= 5:
				Maintransition.handle_transition("res://Scenes/win.tscn")
			else:
				Maintransition.handle_transition("res://Scenes/choose_upgrade.tscn")
		#death
		else:
			Maintransition.handle_transition("res://Scenes/death.tscn")
func drop_food():
	if cooldown or player_stats.ITEMS.is_empty():
		return
	cooldown = true
	var new_food = FALLING_FOOD.instantiate()
	var sprite = new_food.get_child(0) as Sprite2D
	sprite.texture = player_stats.ITEMS[0].texture
	if food_total - player_stats.ITEMS[0].get_amount() < 0:
		leftover_food += abs(food_total - player_stats.ITEMS[0].FoodAmount)
		print("LEFTOVER= ",leftover_food)
		food_total = 0
	else:
		food_total -= player_stats.ITEMS[0].get_amount()
	add_child(new_food)
	new_food.global_position = spawnpoint.global_position
	#print("added: ",player_stats.ITEMS[0].Name)
	player_stats.ITEMS.remove_at(0)
	#play noise and increase pitch slightly
	food_enter.pitch_scale+=0.005
	food_enter.play()
	Global.save_all()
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
