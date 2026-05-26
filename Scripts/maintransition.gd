extends CanvasLayer
var transition_speed = 3.0
@onready var color_rect: ColorRect = $ColorRect
@onready var animation_player: AnimationPlayer = $AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func handle_transition(target_scene:String):
	animation_player.play("Fade_out")
	await animation_player.animation_finished
	get_tree().change_scene_to_file(target_scene)
	animation_player.play("Fade_In")
	await animation_player.animation_finished
