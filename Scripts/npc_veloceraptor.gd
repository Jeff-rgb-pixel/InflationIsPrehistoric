extends Node2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var SPEED = 100
enum State {IDLE,WALKING}
var current_state : State = State.IDLE
const timer_max = 6.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	randomize()
	animated_sprite_2d.modulate = Color(randf(),randf(),randf())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	handle_movement()
	
func handle_movement():
	if current_state == State.IDLE:
		await get_tree().create_timer(randf_range(2,timer_max)).timeout
