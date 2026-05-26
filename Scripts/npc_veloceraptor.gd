extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var money_drop: Sprite2D = $MoneyDrop
@export var money_held : float
@onready var blood_particles: GPUParticles2D = $BloodParticles
@onready var dinonoises: AudioStreamPlayer2D = $DINONOISES
@onready var money: AudioStreamPlayer2D = $Money


var SPEED = 100
enum State {IDLE,WALKING,ATTACKING}
var curState
var movement_direction = ["","LEFT","RIGHT","UP","DOWN"]
var current_movement = ""
@onready var directions:Array[RayCast2D] = [$Directions/UP,$Directions/DOWN,$Directions/RIGHT,$Directions/LEFT]
var current_state : State = State.IDLE
const timer_max = 6.0
var cooldown = false
var pickup = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	animated_sprite_2d.modulate = Color(randf(),randf(),randf())
	money_held = snappedf(randf_range(1,3),0.01)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	handle_movement()
	cooldown = about_to_collide()
	if current_movement == "LEFT":
		animated_sprite_2d.flip_h = true
		velocity.x = -SPEED
		velocity.y = 0
		current_state = State.WALKING
	elif current_movement == "RIGHT":
		animated_sprite_2d.flip_h = false
		velocity.x = SPEED
		velocity.y = 0
		current_state = State.WALKING
	elif current_movement == "UP":
		velocity.y = -SPEED
		velocity.x = 0
		current_state = State.WALKING
	elif current_movement == "DOWN":
		velocity.y = SPEED
		velocity.x = 0
		current_state = State.WALKING
			
	move_and_slide()
	
func handle_animation(delta):
	match curState:
		State.IDLE:
			animated_sprite_2d.play("IDLE")
		State.WALKING:
			animated_sprite_2d.play("WALK")
func handle_movement():
	if cooldown:
		return
	#initiate a random movement
	cooldown = true
	var num = randi_range(0,4)
	if num == 0:
		current_state = State.IDLE
	else:
		current_state = State.WALKING
	#handle idle
	if current_state == State.IDLE:
		velocity = Vector2(0,0)
		await get_tree().create_timer(randf_range(2,timer_max)).timeout
	#handle walking
	else:
		current_movement = movement_direction[num]
		await get_tree().create_timer(randf_range(2,timer_max)).timeout
	#print(current_state)
	cooldown = false
		
func about_to_collide() -> bool:
	if State.WALKING:
		for direction in directions:
			if direction.name == current_movement and direction.is_colliding():
				current_movement = ""
				velocity = Vector2(0,0)
				return false
	return true
func die():
	dinonoises.play()
	set_collision_layer_value(2,false)
	set_physics_process(false)
	money_drop.visible = true
	blood_particles.emitting = true
	var tween = create_tween()
	var offset = Vector2(randf_range(-20, 20), randf_range(30, 10))
	tween.tween_property(money_drop, "position", money_drop.position + offset, 0.2)
	await tween.finished
	%MoneyArea.monitoring = true
	
	
	
func NPC():
	pass


func _on_money_area_body_entered(body: Node2D) -> void:
	if body.has_method("player")and !pickup:
		pickup = true
		money.play()
		Global.PLAYER_MONEY+=money_held
		while dinonoises.playing or money.playing:
			await get_tree().create_timer(0.1).timeout
		self.queue_free()
