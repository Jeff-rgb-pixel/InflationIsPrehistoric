extends Node
@export var PLAYER_MONEY:float
@export var PLAYER_FOOD:float
@export var PLAYER_ATTACK_REFRESH :float
@export var PLAYER_DASH_REFRESH : float
@export var FOSSILS:Array[FossilInfo]
@export var FOOD_NEEDED = 10
@export var Day = 1
@export var Inflation_rate = 0
var foodLevel = 0

# default resources
const DEFAULT_FOSSILS = preload("res://resources/Fossils/AllFossils.tres")
const DEFAULT_FOODS = preload("res://resources/ALL_FOODS.tres")
const DEFAULT_PLAYER_STATS = preload("res://resources/BasePlayerStats.tres")

# runtime references
var ALL_FOSSILS
var ALL_FOODS
var BASE_PLAYER_STATS

func _ready() -> void:
	load_all()

func load_all() -> void:
	if ResourceLoader.exists("user://fossils.tres"):
		ALL_FOSSILS = ResourceLoader.load("user://fossils.tres")
	else:
		ALL_FOSSILS = DEFAULT_FOSSILS.duplicate(true)
	ResourceSaver.save(ALL_FOSSILS, "user://fossils.tres")

	if ResourceLoader.exists("user://foods.tres"):
		ALL_FOODS = ResourceLoader.load("user://foods.tres")
	else:
		ALL_FOODS = DEFAULT_FOODS.duplicate(true)
		ResourceSaver.save(ALL_FOODS, "user://foods.tres")

	if ResourceLoader.exists("user://player_stats.tres"):
		BASE_PLAYER_STATS = ResourceLoader.load("user://player_stats.tres")
	else:
		BASE_PLAYER_STATS = DEFAULT_PLAYER_STATS.duplicate(true)
		ResourceSaver.save(BASE_PLAYER_STATS, "user://player_stats.tres")

func save_all() -> void:
	ResourceSaver.save(ALL_FOSSILS, "user://fossils.tres")
	ResourceSaver.save(ALL_FOODS, "user://foods.tres")
	ResourceSaver.save(BASE_PLAYER_STATS, "user://player_stats.tres")

func reset_all() -> void:
	ALL_FOSSILS = DEFAULT_FOSSILS.duplicate(true)
	ALL_FOODS = DEFAULT_FOODS.duplicate(true)
	BASE_PLAYER_STATS = DEFAULT_PLAYER_STATS.duplicate(true)
	save_all()


func increase_food_needed():
	Inflation_rate = 0
	Day += 1
	FOOD_NEEDED = 10*Day
	Inflation_rate = snapped((Day * randf_range(0.5,0.8)),0.01)
	FOOD_NEEDED = snapped((FOOD_NEEDED * Inflation_rate),0.01)
	print(Day)
	print(Inflation_rate)
