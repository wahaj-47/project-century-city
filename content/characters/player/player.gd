@tool
class_name Player
extends Character

@onready var pcam: PhantomCamera3D = $PhantomCamera3D

@onready var waiting_state: LimboState = $StateMachine/Waiting
@onready var planning_state: LimboState = $StateMachine/Planning
@onready var moving_state: LimboState = $StateMachine/Moving
@onready var interacting_state: LimboState = $StateMachine/Interacting


func _ready() -> void:
	state_machine.add_transition(waiting_state, planning_state, &'plan')
	state_machine.add_transition(planning_state, moving_state, &'movement_started')
	state_machine.add_transition(moving_state, waiting_state, &'movement_ended')
	state_machine.add_transition(planning_state, interacting_state, &'interaction_started')
	state_machine.add_transition(interacting_state, planning_state, &'interaction_ended')

	super._ready()


func _on_turn_started(p_actor_type: Constants.ActorType) -> void:
	if p_actor_type != actor_type: return

	state_machine.dispatch(&"plan")