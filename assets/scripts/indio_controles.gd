extends CharacterBody2D
class_name PlayerController


@export var speed = 10.0
@export var jump_power = 10.0

var speed_multiplier = 30.0
var jump_multiplicator = -30.0
var direction = 0

#const SPEED = 300.0
#const JUMP_VELOCITY = -400.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var fall_time: float = 0.0
@export var max_fall_time: float = 2.0  # segundos antes de morir


func _physics_process(delta):
	if not is_on_floor():
		fall_time += delta
		if fall_time >= max_fall_time:
			_die()
	else:
		fall_time = 0.0	
	
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_power * jump_multiplicator

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * speed * speed_multiplier
	else:
		velocity.x = move_toward(velocity.x, 0, speed * speed_multiplier)

	move_and_slide()

func _die():
	print("El jugador cayó al vacío")
	get_tree().change_scene_to_file("res://assets/scenes/areas/muerte.tscn") # Ajusta la ruta
