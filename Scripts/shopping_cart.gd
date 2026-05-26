extends Node2D
var gotmoney = false
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rotate(deg_to_rad(randf_range(0,360)))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player") and !gotmoney:
		audio_stream_player_2d.play()
		gotmoney = true
		Global.PLAYER_MONEY+=1
		
