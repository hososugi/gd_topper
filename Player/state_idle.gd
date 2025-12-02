class_name State_Idle extends State
@onready var walk: State = $"../Walk"

# When the player enters this state.
func Enter() -> void:
	player.update_animation("Idle")


# When the player exists this state.
func Exit() -> void:
	pass


# Handles _process updates for the state.
func Process(_delta: float) -> State:
	if player.direction != Vector2.ZERO:
		return walk
		
	player.velocity = Vector2.ZERO
	return null


# Handles _physics_process updates for the state.
func Physics(_delta: float) -> State:
	return null


# Handles input for the state.
func HandleInput(_event: InputEvent) -> State:
	return null
