extends Control
@onready var amount: Label = %Amount
@onready var player_stats :VelocorapterStats = load("res://resources/BasePlayerStats.tres")
@onready var food_amount: Label = %FoodAmount
@onready var dash_progress: TextureProgressBar = %DashProgress
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var attack_progress: TextureProgressBar = $Attackemblem/AttackProgress
@onready var fossils_container: HBoxContainer = $VBoxContainer/Fossils/FossilsContainer
signal SprintRefresh
signal AttackRefresh
var offset = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for fossil in Global.FOSSILS:
		var new_fossil = Sprite2D.new()
		new_fossil.position.x += offset
		offset += 35
		fossils_container.add_child(new_fossil)
		new_fossil.texture = fossil.texture
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Dash"):
		reset_dash(Global.PLAYER_DASH_REFRESH)
	if Input.is_action_just_pressed("click"):
		reset_attack(Global.PLAYER_ATTACK_REFRESH)
	amount.text = "$" + str(Global.PLAYER_MONEY)
	food_amount.text = str(Global.PLAYER_FOOD)
#refresh the dash
func reset_dash(time_toFill:float):
	dash_progress.value = 0
	animation_player.play("UseDash")
	var tween = create_tween()
	tween.tween_property(dash_progress, "value", dash_progress.max_value, time_toFill)
	await tween.finished
	emit_signal("SprintRefresh")
#Refresh the attack when it happens
func reset_attack(time_toFill:float):
	attack_progress.value = 0
	animation_player.play("UseAttack")
	var tween = create_tween()
	tween.tween_property(attack_progress, "value", attack_progress.max_value, time_toFill)
	await tween.finished
	emit_signal("AttackRefresh")
