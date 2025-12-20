extends Node2D
@onready var pipes: Node2D = $Pipes
@onready var pipes_2: Node2D = $Pipes2

@onready var city: TextureRect = $City
@onready var city_2: TextureRect = $City2
@onready var floor: TextureRect = $Floor


func _ready() -> void:
	Globals.player_died.connect(dead_pause)
	Globals.score_changed.connect(update_score)
	$CanvasLayer/Button.hide()
	pass

func _on_screenarea_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		$godot.die()

func dead_pause() -> void:
	pipes.moving = false
	pipes_2.moving = false
	city.scrolling = false
	city_2.scrolling = false
	floor.scrolling = false
	$CanvasLayer/Button.show()

func reset_level() -> void:
	if not is_inside_tree():
		return
	get_tree().change_scene_to_file("res://level.tscn")

func update_score() -> void:
	$CanvasLayer/Score_amount.text = " "+str(Globals.points)
	var bonus_speed: float = floor(Globals.points / 10.0) * 0.2
	$Floor.speed = 0.165 +(bonus_speed/10)

func _on_button_pressed() -> void:
	reset_level()
