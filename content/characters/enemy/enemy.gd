@tool
class_name Enemy
extends Character

@onready var interaction_handler: InteractionHandler = $InteractionHandler
@onready var ai_perception_component: AIPerceptionComponent = $AIPerceptionComponent

@onready var planning_state: BTState = $StateMachine/Planning
@onready var waiting_state: LimboState = $StateMachine/Waiting
@onready var executing_state: BTState = $StateMachine/Executing


func _ready() -> void:
	state_machine.add_transition(planning_state, waiting_state, &'turn_commmitted')
	state_machine.add_transition(waiting_state, executing_state, &'turn_started')
	state_machine.add_transition(executing_state, planning_state, &'turn_ended')

	super._ready()


func _on_turn_started(p_actor_type: Constants.ActorType) -> void:
	super(p_actor_type)
	if p_actor_type == actor_type: GameState.activate(actor_type)


func _on_turn_committed(p_actor_type: Constants.ActorType) -> void:
	super(p_actor_type)
	if p_actor_type != actor_type: state_machine.dispatch(&"turn_commmitted")


func get_ai_perception_component() -> AIPerceptionComponent:
	return ai_perception_component


func get_interaction_handler() -> InteractionHandler:
	return interaction_handler
