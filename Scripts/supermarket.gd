extends Node2D
@export var width : int
@export var height : int
@export var shelf_chance: float = 0.8
@export var starting_time : float
@onready var run_timer: Timer = $RunTimer
@onready var time_label: Label = %TimeLabel
@onready var food_needed: Label = %FoodNeeded
@onready var animation_player: AnimationPlayer = $AnimationPlayer

@onready var tile_map: TileMap = $TileMap
var last_width : int
var last_height : int
@onready var veloceraptor: CharacterBody2D = %Veloceraptor
var time_left
#Spawnables here:
const SHELF = preload("uid://bfj65ijh6qqd")
const SHELF_ROWS = [-1,10,20]
var current_shelves : Array = []
const CART = preload("uid://let7xtdrpx2n")
var current_carts : Array = []
const NPC = preload("uid://dg3jlnojvqnfv")
const not_spawnable = [0,1,2,9,10,11,19,20,21,22,30]
var current_NPC : Array = []
const LIGHT = preload("uid://bjaif2jtm4kj1")
const LIGHT_ROWS = [5,15,25]
var current_lights:Array = []
@onready var day_number: Label = %DayNumber
@onready var inflation_rate: Label = %InflationRate



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	starting_time += (15*Global.Day) - 15
	#spawn initial block
	canvas_modulate.color = Color("91c57a")
	day_number.text = "Day: " + str(Global.Day)
	inflation_rate.text = "Inflation " + str(Global.Inflation_rate)
	food_needed.text = "FOOD GOAL: " + str(Global.FOOD_NEEDED)
	last_width = width
	last_height = height
	generate_area(5,width,height)
	#=============timer attributes=============
	time_left = starting_time
	run_timer.timeout.connect(_on_timer_tick)
	run_timer.start()
	update_time_display()
	animation_player.play("Fade_out_labels")
			
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if last_width - int(veloceraptor.position.x/32) <= 15:
		generate_area(last_width,last_width+width,height)
		last_width = last_width+width
	if time_left <=0:
		cleanup()
		Maintransition.handle_transition("res://Scenes/feed_trex.tscn")
func generate_area(start_width:int,end_width:int,height:int):
	#make the floor first
	#print("Printing tiles from: ")
	#print(start_width," : ",end_width)
	var light = Vector2i(0,0)
	var dark = Vector2i(1,0)
	for i in range(0,4):
		for j in range(start_width,end_width):
			tile_map.set_cell(0, Vector2i(j, height+i), 0, Vector2(0,1+i))
			tile_map.set_cell(0, Vector2i(j, -1-i), 0, Vector2(0,4-i))
	for i in range(height):
		for j in range(start_width,end_width):
			var atlas_coords = light if (i + j) % 2 == 0 else dark
			tile_map.set_cell(0, Vector2i(j, i), 0, atlas_coords)
			#set bottom panels
			tile_map.set_cell(2, Vector2i(j, height), 0, Vector2i(0,1))
			

	
	# Spawn shelves in eligible columns
	for j in range(start_width, end_width):
		if j % 4 == 0:
			for row in SHELF_ROWS:
				if randf() < shelf_chance:
					var new_shelf = SHELF.instantiate()
					new_shelf.position = tile_map.map_to_local(Vector2i(j, row))
					add_child(new_shelf)
					current_shelves.append(new_shelf)
					
	# Spawn lights in eligible columns
	for j in range(start_width, end_width):
		if j % 5 == 0:
			for row in LIGHT_ROWS:
				var new_light = LIGHT.instantiate()
				new_light.position = tile_map.map_to_local(Vector2i(j, row))
				add_child(new_light)
				current_lights.append(new_light)
					
	#Spawn Shopping carts
	for j in randi_range(2,5):
		var new_cart = CART.instantiate()
		var randomX = randi_range(start_width,end_width)
		var randomY = randi_range(2,height-2)
		new_cart.position = tile_map.map_to_local(Vector2(randomX,randomY))
		add_child(new_cart)
		current_carts.append(new_cart)
	#Floor effects
	for j in randi_range(5,15):
		var randomX = randi_range(start_width,end_width)
		var randomY = randi_range(0,height-2)
		tile_map.set_cell(1, Vector2i(randomX, randomY), 1, Vector2i(randi_range(0,3),randi_range(0,1)))
	#Npcs
	spawn_npcs(start_width,end_width)



const WALKABLE_ROWS = [5, 15, 25]  # adjust to match your actual floor rows

func spawn_npcs(start_width: int, end_width: int) -> void:
	for j in range(3):
		# build a list of valid positions in this chunk
		var valid_positions = []
		for row in WALKABLE_ROWS:
			for col in range(start_width, end_width):
				var pos = Vector2i(col, row)
				if not is_shelf_at(pos):
					valid_positions.append(pos)
		if valid_positions.is_empty():
			continue  # no valid spots, skip
		# pick a random valid position
		var chosen = valid_positions.pick_random()
		var new_npc = NPC.instantiate()
		new_npc.position = tile_map.map_to_local(chosen)
		add_child(new_npc)
		current_NPC.append(new_npc)

func is_shelf_at(tile_pos: Vector2i) -> bool:
	for shelf in current_shelves:
		var shelf_tile = tile_map.local_to_map(shelf.position)
		if shelf_tile == tile_pos:
			return true
	return false
	

		
func _on_timer_tick():
	time_left-= run_timer.wait_time
	update_time_display()
func update_time_display():
	var minutes = int(time_left)/60
	var seconds = int(time_left)%60
	if time_left<=15:
		red_time()
	if seconds<0:
		seconds = 0
	time_label.text = "%02d:%02d"%[minutes,seconds]
	
func cleanup():
	#clear npcs
	for npc in current_NPC:
		if is_instance_valid(npc):
			npc.queue_free()
	current_NPC.clear()
	#clear carts
	for cart in current_carts:
		if is_instance_valid(cart):
			cart.queue_free()
	current_carts.clear()
	#shelves
	for shelf in current_shelves:
		if is_instance_valid(shelf):
			shelf.queue_free()
	current_shelves.clear()
	for light in current_lights:
		if is_instance_valid(light):
			light.queue_free()
	current_lights.clear()
@onready var canvas_modulate: CanvasModulate = $CanvasModulate
@onready var main_music: AudioStreamPlayer = $MainMusic
func red_time():
	main_music.pitch_scale = 0.85
	canvas_modulate.color = Color("2f0d09")
			
	
