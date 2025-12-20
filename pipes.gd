extends Node2D

var moving: bool = true
var speed: float = 2.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position.y = randi_range(150, 450)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	if moving:
		var bonus_speed: float = floor(Globals.points / 10.0) * 0.2
		global_position.x -= speed + bonus_speed

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	global_position.x = 660
	global_position.y = randi_range(150, 450)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.die()

func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and body.accepting_input :
		body.die()

func _on_point_gain_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Globals.add_points(1)
		$PointSFX.play()
