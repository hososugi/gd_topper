class_name State_Walk extends State
@export var move_speed: float = 100.0
@onready var idle: State = $"../Idle"

# When the player enters this state.
func Enter() -> void:
	player.update_animation("Walk")


# When the player exists this state.
func Exit() -> void:
	pass


# Handles _process updates for the state.
func Process(_delta: float) -> State:
	if player.direction == Vector2.ZERO:
		return idle
	
	player.velocity = player.direction * move_speed
	
	# If direction changes while walking, update
	if player.set_direction():
		player.update_animation("Walk")
		
	return null


# Handles _physics_process updates for the state.
func Physics(_delta: float) -> State:
	return null


# Handles input for the state.
func HandleInput(_event: InputEvent) -> State:
	return null
