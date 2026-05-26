extends Node2D
@onready var fossil_1_sprite: Sprite2D = $Podium1/Fossil1Sprite
@onready var fossil_2_sprite: Sprite2D = $Podium2/Fossil2Sprite
@onready var fossil_3_sprite: Sprite2D = $Podium3/Fossil3Sprite
@onready var description_1: RichTextLabel = $CanvasLayer/Control/NinePatchRect/HBoxContainer/Fossil/Description1
@onready var description_2: RichTextLabel = $CanvasLayer/Control/NinePatchRect/HBoxContainer/Fossil2/Description2
@onready var description_3: RichTextLabel = $CanvasLayer/Control/NinePatchRect/HBoxContainer/Fossil3/Description3
@onready var light_1: PointLight2D = %Light1
@onready var light_2: PointLight2D = %Light2
@onready var light_3: PointLight2D = %Light3
@onready var button_1: Button = $CanvasLayer/Control/NinePatchRect/HBoxContainer/Fossil/Button1
@onready var button_2: Button = $CanvasLayer/Control/NinePatchRect/HBoxContainer/Fossil2/Button2
@onready var button_3: Button = $CanvasLayer/Control/NinePatchRect/HBoxContainer/Fossil3/Button3
@onready var fossilbreak_1: AnimatedSprite2D = %Fossilbreak1
@onready var fossilbreak_2: AnimatedSprite2D = %Fossilbreak2
@onready var fossilbreak_3: AnimatedSprite2D = %Fossilbreak3
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
var ALL_FOSSILS = Global.ALL_FOSSILS
var ALL_FOODS = Global.ALL_FOODS
var fossil1:FossilInfo
var fossil2:FossilInfo
var fossil3:FossilInfo
var fossil1Locked = false
var fossil2Locked = false
var fossil3Locked = false
var selected = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ALL_FOSSILS.Fossils.shuffle()
	fossil1 = ALL_FOSSILS.Fossils[0]
	fossil_1_sprite.texture = fossil1.texture
	if fossil1.level==0:
		description_1.text = fossil1.description + "\n[color=#4CAF50]" + str(fossil1.amount + ((fossil1.level+1) * fossil1.increment)) + "[/color]"
	else:
		var current_value = snapped(fossil1.amount + (fossil1.level * fossil1.increment), 0.01)
		var next_bonus = snapped(fossil1.increment, 0.01)
		description_1.text = fossil1.description + "\n[color=green]" + str(current_value) + " (+" + str(next_bonus) + " per level)[/color]"
	#=========Fossil 2==============
	fossil2 = ALL_FOSSILS.Fossils[1]
	fossil_2_sprite.texture = fossil2.texture
	if fossil2.level==0:
		description_2.text = fossil2.description + "\n[color=#4CAF50]" + str(fossil2.amount+ ((fossil2.level+1) * fossil2.increment)) + "[/color]"
	else:
		var current_value = snapped(fossil2.amount + (fossil2.level * fossil2.increment), 0.01)
		var next_bonus = snapped(fossil2.increment, 0.01)
		description_2.text = fossil2.description + "\n[color=green]" + str(current_value) + " (+" + str(next_bonus) + " per level)[/color]"
	#=============Fossil3============
	fossil3 = ALL_FOSSILS.Fossils[2]
	fossil_3_sprite.texture = fossil3.texture
	if fossil3.level==0:
		description_3.text = fossil3.description + "\n[color=#4CAF50]" + str(fossil3.amount + ((fossil3.level+1) * fossil3.increment)) + "[/color]"
	else:
		var current_value = snapped(fossil3.amount + (fossil3.level * fossil3.increment), 0.01)
		var next_bonus = snapped(fossil3.increment, 0.01)
		description_3.text = fossil3.description + "\n[color=green]" + str(current_value) + " (+" + str(next_bonus) + " per level)[/color]"




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_1_pressed() -> void:
	if selected>=2 or fossil1Locked:
		return
	selected +=1
	fossil1Locked = true
	light_1.visible = false
	button_1.visible = false
	#play_corresponding animation
	fossilbreak_1.visible = true
	fossil_1_sprite.visible = false
	fossilbreak_1.play("default")
	if fossil1.modifier_for == "Food":
		print("Upgrading food")
		for food in ALL_FOODS.Foods:
			food.level += 1
	audio_stream_player_2d.play()
	if fossil1.level==0:
		Global.FOSSILS.append(fossil1)
	fossil1.level += 1
	Global.save_all()
	#transition to next day
	if selected > 1:
		Global.increase_food_needed()
		Maintransition.handle_transition("res://Scenes/supermarket.tscn")


func _on_button_2_pressed() -> void:
	if selected>=2 or fossil2Locked:
		return
	selected +=1
	fossil2Locked = true
	light_2.visible = false
	button_2.visible = false
	#play_corresponding animation
	fossilbreak_2.visible = true
	fossil_2_sprite.visible = false
	fossilbreak_2.play("default")
	audio_stream_player_2d.play()
	if fossil2.modifier_for == "Food":
		print("Upgrading food")
		for food in ALL_FOODS.Foods:
			food.level += 1
	if fossil2.level==0:
		Global.FOSSILS.append(fossil2)
	fossil2.level += 1
	Global.save_all()
		#transition to next day
	if selected > 1:
		Global.increase_food_needed()
		Maintransition.handle_transition("res://Scenes/supermarket.tscn")


func _on_button_3_pressed() -> void:
	if selected>=2 or fossil3Locked:
		return
	selected +=1
	fossil3Locked = true
	light_3.visible = false
	button_3.visible = false
		#play_corresponding animation
	fossilbreak_3.visible = true
	fossil_3_sprite.visible = false
	fossilbreak_3.play("default")
	audio_stream_player_2d.play()
	if fossil3.modifier_for == "Food":
		print("Upgrading food")
		for food in ALL_FOODS.Foods:
			food.level += 1
	if fossil3.level==0:
		Global.FOSSILS.append(fossil3)
	fossil3.level += 1
	Global.save_all()
		#transition to next day
	if selected > 1:
		Global.increase_food_needed()
		Maintransition.handle_transition("res://Scenes/supermarket.tscn")
		
