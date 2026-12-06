extends LimboState

@onready var crosshair = %Crosshair

@export var target_query: GameCursorQuery
@export var character_movement_component: CharacterMovementComponent

var _map: AStarGridMap


func _setup() -> void:
	assert(character_movement_component != null, "Character movement component not found")


func _enter() -> void:
	_map = blackboard.get_var("map")
	crosshair.show()


func _exit() -> void:
	crosshair.hide()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		character_movement_component.look_at(crosshair.global_position)
		var hit_result = target_query.find_target(agent)

		if hit_result.is_empty(): return

		var snapped_position = _map.to_world_coords(_map.to_grid_coords(hit_result.position))
		
		if snapped_position.is_equal_approx(agent.global_position): return
		
		var path = _map.get_world_path(agent.global_position, snapped_position)

		# The player_path variable exists on the top-level blackboard so it can be shared between agents
		blackboard.top().set_var("player_target_position", snapped_position)
		blackboard.top().set_var("player_path", path)
		blackboard.top().set_var("turn_budget", path.size())

		crosshair.set_location(snapped_position)
		crosshair.draw_trail(path)

	if event.is_action_pressed("interact"):
		var hit_result = target_query.find_target(agent)

		if hit_result.is_empty(): return
		if hit_result.collider is not InteractionHandler: return
		
		blackboard.set_var("interaction_target", hit_result.collider)
		dispatch(&'interaction_started')
		
	if event.is_action_pressed("move"):
		dispatch(&'movement_started')
		
