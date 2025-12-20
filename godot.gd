extends CharacterBody2D

@onready var sprite: Sprite2D = $Sprite2D

var start_pos: Vector2

const JUMP_VELOCITY := -350.0

const UP_ROTATION := deg_to_rad(-25.0)
const DOWN_ROTATION := deg_to_rad(90.0)
const ROTATION_SPEED := 4.0

var accepting_input: bool = true

func _ready() -> void:
	start_pos = global_position

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
 
	if Input.is_action_just_pressed("jump") and accepting_input:
		velocity.y = JUMP_VELOCITY
		sprite.rotation = UP_ROTATION
		$jumpsfx.play()

	move_and_slide ()

	if velocity.y > 0.0:
		sprite.rotation = lerp(
			sprite.rotation,
			DOWN_ROTATION,
			ROTATION_SPEED * delta
		)

func _on_screen_mouse_entered() -> void:
	pass

func die() -> void:
	Globals.player_died.emit()
	accepting_input = false
	$hitsfx.play()
