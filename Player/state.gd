# Blueprint state for individual player states.
class_name State extends Node


static var player: Player


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# When the player enters this state.
func Enter() -> void:
	pass


# When the player exists this state.
func Exit() -> void:
	pass
	

# Handles _process updates for the state.
func Process(_delta: float) -> State:
	return null


# Handles _physics_process updates for the state.
func Physics(_delta: float) -> State:
	return null


# Handles input for the state.
func HandleInput(_event: InputEvent) -> State:
	return null
