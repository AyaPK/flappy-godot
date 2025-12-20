extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position.y = randi_range(150, 450)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	global_position.x -= 2

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	global_position.x = 660
	global_position.y = randi_range(150, 450)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		bdie()

func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		bdie()

func bdie() -> void:
	call_deferred("reset_level")

func reset_level() -> void:
	get_tree().change_scene_to_file("res://level.tscn")
