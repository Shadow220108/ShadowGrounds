extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0
var spawn_position : Vector2 


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	update_animation()
	
func update_animation():
	if velocity.x > 0:
		$AnimationPlayer.play("run")
		$AnimationPlayer.flip_h = false
	elif velocity.x < 0:
		$AnimationPlayer.play("run")
		$AnimationPlayer.flip_h = true
	else:
		$AnimationPlayer.play("idle") 

func check_death():
	if global_position.y > 180:
		respawn()

func respawn():
	global_position = spawn_position
	velocity=Vector2.ZERO
