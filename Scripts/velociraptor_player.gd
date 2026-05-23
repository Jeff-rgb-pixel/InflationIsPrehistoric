extends CharacterBody2D
@onready var ray_cast_2d: RayCast2D = %RayCast2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var player_stats : VelocorapterStats

@export var SPEED : float
const JUMP_VELOCITY = -400.0
@export var DASH_MULTIPLIER : float
@export var DASH_DURATION : float
var DASH_timer = 0.0
var dashing = false
enum State { IDLE, RUN, WALK }
var cur_state: State = State.IDLE
func _ready() -> void:
	SPEED = player_stats.SPEED
	DASH_MULTIPLIER = player_stats.DASH_MULTIPLIER
	DASH_DURATION = player_stats.DASH_DURATION
	#set money to initial money amount, any further modifications will be made to global
	Global.PLAYER_MONEY = player_stats.MONEY
func _physics_process(delta: float) -> void:
	
	handle_animation(delta)


	# Handle jump.
	if Input.is_action_just_pressed("Jump") and ray_cast_2d.is_colliding(): #to add better control of the jumps
		velocity.y = JUMP_VELOCITY
	if Input.is_action_just_pressed("Dash"):
		handle_dash(delta)

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Vector2(Input.get_axis("LEFT", "RIGHT"),Input.get_axis("UP", "DOWN")).normalized()  # normalized prevents faster diagonal movement
	
	if dashing:
		DASH_timer-=delta
		if DASH_timer<=0:
			dashing = false
	elif direction!= Vector2.ZERO:
		velocity = direction * SPEED
	else:
		cur_state = State.IDLE
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
	
	if velocity.x > 0:
		animated_sprite_2d.flip_h = false
	elif velocity.x < 0:
		animated_sprite_2d.flip_h = true
	move_and_slide()
	
func handle_dash(delta):
	dashing = true
	DASH_timer = DASH_DURATION
	var dir := Vector2(Input.get_axis("LEFT", "RIGHT"),Input.get_axis("UP", "DOWN")).normalized()
	if dir==Vector2.ZERO:
		dir = Vector2(-1 if animated_sprite_2d.flip_h else 1,0)
	velocity = dir*SPEED*DASH_MULTIPLIER
		
func handle_animation(delta):
	match cur_state:
		State.IDLE:
			animated_sprite_2d.play("IDLE")
	
func player():
	pass

func add_food(food:food_item):
	player_stats.ITEMS.append(food)
	#Add ability to get the food modifier
	Global.PLAYER_FOOD += food.FoodAmount
	print(" ADDED: ",food.Name)
	ResourceSaver.save(player_stats,"res://resources/BasePlayerStats.tres")
