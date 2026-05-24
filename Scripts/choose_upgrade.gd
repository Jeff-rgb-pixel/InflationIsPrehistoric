extends CanvasLayer
@onready var fossil_1_sprite: Sprite2D = $Control/NinePatchRect/HBoxContainer/Fossil/Panel/Fossil1Sprite
@onready var fossil_2_sprite: Sprite2D = $Control/NinePatchRect/HBoxContainer/Fossil2/Panel/Fossil2Sprite
@onready var fossil_3_sprite: Sprite2D = $Control/NinePatchRect/HBoxContainer/Fossil3/Panel/Fossil3Sprite
@onready var description_1: RichTextLabel = $Control/NinePatchRect/HBoxContainer/Fossil/Description1
@onready var description_2: RichTextLabel = $Control/NinePatchRect/HBoxContainer/Fossil2/Description2
@onready var description_3: RichTextLabel = $Control/NinePatchRect/HBoxContainer/Fossil3/Description3
const ALL_FOSSILS = preload("uid://dsjuaujffibee")
var fossil1:FossilInfo
var fossil2:FossilInfo
var fossil3:FossilInfo
var selected = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ALL_FOSSILS.Fossils.shuffle()
	fossil1 = ALL_FOSSILS.Fossils[0]
	fossil_1_sprite.texture = fossil1.texture
	if fossil1.level==0:
		description_1.text = fossil1.description + "\n[color=#4CAF50]" + str(fossil1.amount) + "[/color]"
	else:
		description_1.text = fossil1.description + "\n[color=green]" + str(fossil1.amount) + " +" + str(fossil1.level * fossil1.increment) + "[/color]"
	#=========Fossil 2==============
	fossil2 = ALL_FOSSILS.Fossils[1]
	fossil_2_sprite.texture = fossil2.texture
	if fossil2.level==0:
		description_2.text = fossil2.description + "\n[color=#4CAF50]" + str(fossil2.amount) + "[/color]"
	else:
		description_2.text = fossil2.description + "\n[color=green]" + str(fossil2.amount) + " +" + str(fossil2.level * fossil2.increment) + "[/color]"
	#=============Fossil3============
	fossil3 = ALL_FOSSILS.Fossils[2]
	fossil_3_sprite.texture = fossil3.texture
	if fossil3.level==0:
		description_3.text = fossil3.description + "\n[color=#4CAF50]" + str(fossil3.amount) + "[/color]"
	else:
		description_3.text = fossil3.description + "\n[color=green]" + str(fossil3.amount) + " +" + str(fossil3.level * fossil3.increment) + "[/color]"




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_1_pressed() -> void:
	if selected:
		return
	selected = true
	if fossil1.level==0:
		Global.FOSSILS.append(fossil1)
	fossil1.level += 1
	ResourceSaver.save(ALL_FOSSILS,"res://resources/Fossils/AllFossils.tres")
	Global.increase_food_needed()
	Maintransition.handle_transition("res://Scenes/supermarket.tscn")


func _on_button_2_pressed() -> void:
	if selected:
		return
	selected = true
	if fossil2.level==0:
		Global.FOSSILS.append(fossil2)
	fossil2.level += 1
	ResourceSaver.save(ALL_FOSSILS,"res://resources/Fossils/AllFossils.tres")
	Global.increase_food_needed()
	Maintransition.handle_transition("res://Scenes/supermarket.tscn")


func _on_button_3_pressed() -> void:
	if selected:
		return
	selected = true
	if fossil3.level==0:
		Global.FOSSILS.append(fossil3)
	fossil3.level += 1
	ResourceSaver.save(ALL_FOSSILS,"res://resources/Fossils/AllFossils.tres")
	Global.increase_food_needed()
	Maintransition.handle_transition("res://Scenes/supermarket.tscn")
