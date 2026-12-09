@tool
class_name Enemy
extends Character

@onready var interaction_handler: InteractionHandler = $InteractionHandler
@onready var ai_perception_component: AIPerceptionComponent = $AIPerceptionComponent

@onready var planning_state: BTState = $StateMachine/Planning
@onready var validating_state: BTState = $StateMachine/Validating
@onready var executing_state: BTState = $StateMachine/Executing
@onready var waiting_state: LimboState = $StateMachine/Waiting


func _ready() -> void:
	state_machine.add_transition(planning_state, validating_state, &'validate')
	state_machine.add_transition(waiting_state, executing_state, &'execute')
	state_machine.add_transition(waiting_state, planning_state, &'plan')
	state_machine.add_transition(state_machine.ANYSTATE, waiting_state, &"wait", func() -> bool: return not pending_kill)

	state_machine.active_state_changed.connect(
		func(current, previous) -> void:
			print(name, ": State Change: ", previous, " => ", current)
	)

	super._ready()


func _on_turn_started(p_actor_type: Constants.ActorType) -> void:
	if p_actor_type != actor_type:
		state_machine.dispatch(&"plan")
	else:
		state_machine.dispatch(&"execute")
		GameState.activate(actor_type)


func _on_turn_committed(p_actor_type: Constants.ActorType) -> void:
	if p_actor_type != actor_type: state_machine.dispatch(&"validate")


func end_turn():
	state_machine.dispatch(&"wait")
	super.end_turn()


func get_ai_perception_component() -> AIPerceptionComponent:
	return ai_perception_component


func get_interaction_handler() -> InteractionHandler:
	return interaction_handler


func request_kill(target: Node) -> bool:
	return KillResolver.request_kill(self, target)
