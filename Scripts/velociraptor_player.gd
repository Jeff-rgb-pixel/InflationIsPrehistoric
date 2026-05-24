extends CharacterBody2D
@onready var ray_cast_2d: RayCast2D = %RayCast2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var bite: Area2D = %BITE
@onready var ground_particles: GPUParticles2D = $GroundParticles
@export var player_stats : VelocorapterStats

@export var SPEED : float
#preload NEEDED FOSSILS
const SPEED_FOSSIL = preload("uid://7wv2v1ot76il")

const JUMP_VELOCITY = -400.0
#DASHING STUFF
@export var DASH_MULTIPLIER : float
@export var DASH_DURATION : float
var dashing = false
var dash_cooldown = true
var dash_timer = 0.0
#ATTACK STUFF
var attack_cooldown = true

enum State { IDLE, DASH, WALK,ATTACK, DYING}
var cur_state: State = State.IDLE
func _ready() -> void:
	SPEED += SPEED_FOSSIL.get_amount()
	bite.monitoring = false
	SPEED = player_stats.SPEED
	DASH_MULTIPLIER = player_stats.DASH_MULTIPLIER
	DASH_DURATION = player_stats.DASH_DURATION
	#set money to initial money amount, any further modifications will be made to global
	Global.PLAYER_MONEY = player_stats.MONEY
	Global.PLAYER_FOOD = 0.0
	
func _physics_process(delta: float) -> void:
	
	handle_animation(delta)


	# Handle jump.
	if Input.is_action_just_pressed("Jump") and ray_cast_2d.is_colliding(): #to add better control of the jumps
		velocity.y = JUMP_VELOCITY
	if Input.is_action_just_pressed("Dash")and dash_cooldown:
		handle_dash(delta)
	if Input.is_action_just_pressed("click") and attack_cooldown:
		handle_attack()


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Vector2(Input.get_axis("LEFT", "RIGHT"),Input.get_axis("UP", "DOWN")).normalized()  # normalized prevents faster diagonal movement
	
	if dashing:
		dash_timer-=delta
		if dash_timer<=0:
			dashing = false
			cur_state = State.IDLE
	elif direction!= Vector2.ZERO:
		velocity = direction * SPEED
		
	else:
		cur_state = State.IDLE
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
	
	if velocity.x > 0:
		animated_sprite_2d.flip_h = false
		bite.rotation = deg_to_rad(0)
	elif velocity.x < 0:
		animated_sprite_2d.flip_h = true
		bite.rotation = deg_to_rad(180)
	if cur_state != State.IDLE and cur_state != State.DYING:
		ground_particles.emitting = false
	else:
		ground_particles.emitting = true
	move_and_slide()
	
func handle_dash(delta):
	dashing = true
	dash_cooldown = false
	cur_state = State.DASH
	dash_timer = DASH_DURATION
	var dir := Vector2(Input.get_axis("LEFT", "RIGHT"),Input.get_axis("UP", "DOWN")).normalized()
	if dir==Vector2.ZERO:
		dir = Vector2(-1 if animated_sprite_2d.flip_h else 1,0)
	velocity = dir*SPEED*DASH_MULTIPLIER
		
func handle_animation(delta):
	match cur_state:
		State.IDLE:
			animated_sprite_2d.play("IDLE")
		State.DASH:
			animated_sprite_2d.play("DASH")
func handle_attack():
	attack_cooldown = false
	cur_state = State.ATTACK
	bite.monitoring = true
	await get_tree().create_timer(1.5).timeout
	bite.monitoring = false
	cur_state = State.IDLE
	
func player():
	pass

func add_food(food:food_item):
	player_stats.ITEMS.append(food)
	#Add ability to get the food modifier
	Global.PLAYER_FOOD += food.FoodAmount
	print(" ADDED: ",food.Name)
	ResourceSaver.save(player_stats,"res://resources/BasePlayerStats.tres")


func _on_player_ui_sprint_refresh() -> void:
	dash_cooldown = true


func _on_bite_body_entered(body: Node2D) -> void:
	if body.has_method("NPC"):
		body.die()

func _on_player_ui_attack_refresh() -> void:
	attack_cooldown = true
