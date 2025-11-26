extends CharacterBody2D

const speed = 100
var current_direction = "none"
var is_walking = false
var animator = null


func _ready():
	animator = $AnimatedSprite2D
	animator.play("Idle_D")

func _physics_process(delta: float) -> void:
	player_movement(delta)


func player_movement(delta):
	if Input.is_action_pressed("ui_right"):
		current_direction = "R"
		is_walking  = true
		velocity.x = speed
		velocity.y = 0
	elif Input.is_action_pressed("ui_left"):
		current_direction = "L"
		is_walking  = true
		velocity.x = -speed
		velocity.y = 0
	elif Input.is_action_pressed("ui_up"):
		current_direction = "U"
		is_walking  = true
		velocity.x = 0
		velocity.y = -speed
	elif Input.is_action_pressed("ui_down"):
		current_direction = "D"
		is_walking  = true
		velocity.x = 0
		velocity.y = speed
	else:
		is_walking  = false
		velocity.x = 0
		velocity.y = 0
	
	play_animation()
	move_and_slide()
	
func play_animation():
	var animation_direction = current_direction
	
	if current_direction == "L":
		animation_direction = "R"
		animator.flip_h = true
	else:
		animator.flip_h = false
	
	if is_walking == true:
		animator.play("Walk_"+animation_direction)
	else:
		animator.play("Idle_"+animation_direction)
	
	
