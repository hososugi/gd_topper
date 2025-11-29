extends CharacterBody2D

const speed = 100
var input_direction = Vector2.ZERO
var is_walking = false
var animator = null
var last_direction = "Down"
const directions = {
	Vector2.UP: "Up",
	Vector2.DOWN: "Down",
	Vector2.RIGHT: "Right",
	Vector2.LEFT: "Left",
}


func _ready():
	animator = $AnimatedSprite2D
	animator.play("Idle_Down")


func _physics_process(delta: float) -> void:
	get_input(delta)
	play_animation()
	move_and_slide()


func get_input(delta):
	input_direction = Input.get_vector("left", "right", "up", "down")
	velocity = input_direction * speed
	last_direction = directions.get(input_direction, last_direction)
	print("input_direction: ", input_direction)
	print("last_direction:", last_direction)
	
	
func play_animation():
	var animation_direction = last_direction
	is_walking = !input_direction.is_zero_approx()
	
	if input_direction == Vector2.LEFT or last_direction == "Left":
		animator.flip_h = true
		animation_direction = "Right"
	else:
		animator.flip_h = false
	
	print("is_walking: ", is_walking, ", last_direction: ", last_direction, ", animation_direction: ", animation_direction)
	if is_walking == true:
		animator.play("Walk_"+animation_direction)
	else:
		animator.play("Idle_"+animation_direction)
	
	
