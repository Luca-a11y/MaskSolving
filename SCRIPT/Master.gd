extends Node


var states : Dictionary
var current_state : State

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children(true):
		if child is State:
			states.set(child.name.to_lower(), child)
			child.transition.connect(transition_to)
	
	current_state.eneter()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	current_state.update(delta)


func _physics_process(delta: float) -> void:
	current_state.physics_update(delta)


func transition_to(from : State, to : String):
	if states.get(to):
		current_state.exit()
		current_state = states.get(to)
		current_state.enter()
