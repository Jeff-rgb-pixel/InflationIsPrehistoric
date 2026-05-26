extends CharacterBody2D
@onready var ray_cast_2d: RayCast2D = %RayCast2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var bite: Area2D = %BITE
@onready var ground_particles: GPUParticles2D = $GroundParticles
@onready var dino_noises: AudioStreamPlayer2D = $DinoNoises
@onready var dino_noises2: AudioStreamPlayer2D = $DinoNoises2
var player_stats = Global.BASE_PLAYER_STATS
@export var particle_directions : Array[ParticleProcessMaterial] = [preload("uid://wmcythhjiw5c"),preload("uid://rxbc7hfh7umq")]
@export var SPEED : float

#preload NEEDED FOSSILS
const SPEED_FOSSIL = preload("uid://7wv2v1ot76il")
const ATTACK_SPEED_FOSSIL = preload("uid://bhrwldjg2guqb")
const DASH_SPEED_FOSSIL = preload("uid://bjwqgyqfo8smo")

const JUMP_VELOCITY = -400.0

#DASHING STUFF
@export var DASH_MULTIPLIER : float
@export var DASH_DURATION : float
var dashing = false
var dash_cooldown = true
var dash_timer = 0.0
#ATTACK STUFF
var attack_cooldown = true
var attack_duration = 0.3

enum State { IDLE, DASH, WALK,ATTACK, DYING}
var cur_state: State = State.IDLE
func _ready() -> void:
	SPEED = player_stats.SPEED + SPEED_FOSSIL.get_amount()
	Global.PLAYER_ATTACK_REFRESH = player_stats.ATTACK_REFRESH - ATTACK_SPEED_FOSSIL.get_amount()
	Global.PLAYER_DASH_REFRESH = player_stats.DASH_REFRESH - DASH_SPEED_FOSSIL.get_amount()
	#print("ATTACK FOSSIL level: ", ATTACK_SPEED_FOSSIL.level)
	print("Current_PlayerSpeed = ",SPEED)
	print("Current_PlayerATTACK = ",Global.PLAYER_ATTACK_REFRESH)
	print("Current_PlayerDASH = ",Global.PLAYER_DASH_REFRESH)
	bite.monitoring = false
	DASH_MULTIPLIER = player_stats.DASH_MULTIPLIER
	DASH_DURATION = player_stats.DASH_DURATION
	#set money to initial money amount, any further modifications will be made to global
	Global.PLAYER_MONEY = player_stats.MONEY
	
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
		if cur_state != State.ATTACK:
			cur_state = State.WALK
		
	else:
		if cur_state != State.ATTACK:
			cur_state = State.IDLE
		velocity = velocity.move_toward(Vector2.ZERO, SPEED)
	
	if velocity.x > 0:
		animated_sprite_2d.flip_h = false
		bite.rotation = deg_to_rad(0)
		ground_particles.process_material = particle_directions[0]
	elif velocity.x < 0:
		animated_sprite_2d.flip_h = true
		bite.rotation = deg_to_rad(180)
		ground_particles.process_material = particle_directions[1]
	if cur_state != State.IDLE and cur_state != State.DYING:
		ground_particles.emitting = true
	else:
		ground_particles.emitting = false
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
		State.WALK:
			animated_sprite_2d.play("WALK")
			if !dino_noises.playing:
				dino_noises.pitch_scale=randf_range(0.8,1.2)
				dino_noises.play()
		State.ATTACK:
			animated_sprite_2d.play("ATTACK")
			
func handle_attack():
	attack_cooldown = false
	cur_state = State.ATTACK
	bite.monitoring = true
	dino_noises2.play()
	await get_tree().create_timer(attack_duration).timeout
	bite.monitoring = false
	cur_state = State.IDLE
	
func player():
	pass

func add_food(food:food_item):
	player_stats.ITEMS.append(food)
	#Add ability to get the food modifier
	Global.PLAYER_FOOD += food.get_amount()
	#print(" ADDED: ",food.Name)
	Global.save_all()


func _on_player_ui_sprint_refresh() -> void:
	dash_cooldown = true


func _on_bite_body_entered(body: Node2D) -> void:
	if body.has_method("NPC"):
		body.die()

func _on_player_ui_attack_refresh() -> void:
	attack_cooldown = true
