# Managest the list of states and changing between them.
class_name PlayerStateMachine extends Node

var states: Array[State]
var previous_state: State
var current_state: State


# Called when the node enters the scene tree for the first time.
func _ready():
	process_mode = Node.PROCESS_MODE_DISABLED


func Initialize(player: Player) -> void:
	states = []
	
	# Get all the states in the current state machine
	for child in get_children():
		if child is State:
			states.append(child)
	
	if states.size() > 0:
		states[0].player = player
		ChangeState(states[0])
		process_mode = Node.PROCESS_MODE_INHERIT


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Change to the next state after the current state is processed.
	ChangeState(current_state.Process(delta))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	# Change to the next state after the current state is processed.
	ChangeState(current_state.Physics(delta))


# Pass through the events for input that haven't been handled.
func _unhandled_input(event: InputEvent) -> void:
	ChangeState(current_state.HandleInput(event))


func ChangeState(new_state: State) -> void:
	# Check if the new state is the same as the current state and not null.
	if new_state != null && new_state != current_state:
		# Exit the current state if there is one.
		if current_state:
			current_state.Exit()
		
		previous_state = current_state
		current_state = new_state
		current_state.Enter()
