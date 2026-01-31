extends Node

var states : Dictionary
@export var current_state : State

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children():
		if child is State:
			states.set(child.name.to_lower(), child)
			child.transition.connect(transition_to)
	
	current_state.enter()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	current_state.update(delta)


func _physics_process(delta: float) -> void:
	current_state.physics_update(delta)


func transition_to(new_state: String):
	if states.get(new_state.to_lower()):
		current_state.exit()
		current_state = states.get(new_state.to_lower())
		
		current_state.enter()
