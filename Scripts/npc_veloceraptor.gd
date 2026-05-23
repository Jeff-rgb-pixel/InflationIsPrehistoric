extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var SPEED = 100
enum State {IDLE,WALKING,ATTACKING}
var movement_direction = ["","LEFT","RIGHT","UP","DOWN"]
var current_movement = ""
@onready var directions:Array[RayCast2D] = [$Directions/UP,$Directions/DOWN,$Directions/RIGHT,$Directions/LEFT]
var current_state : State = State.IDLE
const timer_max = 6.0
var cooldown = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	animated_sprite_2d.modulate = Color(randf(),randf(),randf())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	handle_movement()
	cooldown = about_to_collide()
	if current_movement == "LEFT":
		animated_sprite_2d.flip_h = true
		velocity.x = -SPEED
		velocity.y = 0
	elif current_movement == "RIGHT":
		animated_sprite_2d.flip_h = false
		velocity.x = SPEED
		velocity.y = 0
	elif current_movement == "UP":
		velocity.y = -SPEED
		velocity.x = 0
	elif current_movement == "DOWN":
		velocity.y = SPEED
		velocity.x = 0
			
	move_and_slide()
	
	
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
	
