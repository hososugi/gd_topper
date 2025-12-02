class_name Player extends CharacterBody2D

var animator: AnimatedSprite2D = null
var state_machine: PlayerStateMachine = null
const speed: float = 100
var direction: Vector2 = Vector2.ZERO
var previous_direction: Vector2 = Vector2.ZERO


func _ready():
	animator = $AnimatedSprite2D
	state_machine = $StateMachine
	
	state_machine.Initialize(self)
	#animator.play("Idle_Down") # TODO: remove once state is fully set up.


func _process(delta):
	get_input(delta)
	pass


func _physics_process(delta: float) -> void:
	move_and_slide()


func get_input(delta: float) -> void:
	direction.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	direction.y = Input.get_action_strength("down") - Input.get_action_strength("up")
	#print("input direction: ", direction)


func set_direction() -> bool:
	# No need to update the direction if there is no direction input.
	if direction == Vector2.ZERO:
		return false
		
	var new_direction: Vector2 = direction
		
	if direction.y == 0:
		new_direction = Vector2.LEFT if direction.x < 0 else Vector2.RIGHT
	elif direction.x == 0:
		new_direction = Vector2.UP if direction.y < 0 else Vector2.DOWN
	
	# No need to update the direction if it's the same as before.
	if new_direction == previous_direction:
		return false
	
	previous_direction = direction
	direction = new_direction
	# Flip if the direction is left because we only have the right animation.
	animator.flip_h = true if direction == Vector2.LEFT else false
	#sprite.scale.x = -1 if direction == Vector2.LEFT else 1
	print("previous_direction: ", previous_direction, ", direction: ", direction, ", flip_h: ", animator.flip_h)
		
	return true


func get_animation_direction() -> String:
	if previous_direction == Vector2.DOWN:
		return "Down"
	elif previous_direction == Vector2.UP:
		return "Up"
	else:
		return "Right"


func update_animation(state: String) -> void:
	var animation_direction = get_animation_direction()
	print("update animation: "+state+"_"+animation_direction, ", fli_h: ", animator.flip_h)
	animator.play(state+"_"+animation_direction)
