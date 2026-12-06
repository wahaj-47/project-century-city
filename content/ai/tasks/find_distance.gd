## FindDistance
@tool
extends BTAction

@export var to_var: StringName
@export var output_var: StringName

var _map: AStarGridMap


# Display a customized name (requires @tool).
func _generate_name() -> String:
	return "FindDistance: Distance to " + LimboUtility.decorate_var(to_var) + LimboUtility.decorate_output_var(output_var)


# Called each time this task is entered.
func _enter() -> void:
	_map = blackboard.get_var("map")


# Called each time this task is ticked (aka executed).
func _tick(_delta: float) -> Status:
	var to = blackboard.get_var(to_var)
	var distance = _map.distance_to(agent.global_position, to)

	blackboard.set_var(output_var, distance)
	return SUCCESS


# Strings returned from this method are displayed as warnings in the behavior tree editor (requires @tool).
func _get_configuration_warnings() -> PackedStringArray:
	var warnings := PackedStringArray()
	return warnings
