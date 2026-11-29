@tool
extends BTAction

@export var to_var: StringName
@export var budget_var: StringName
@export var path_var: StringName

var _map: AStarGridMap


# Display a customized name (requires @tool).
func _generate_name() -> String:
	return "CalculatePath: Compute path to $" + to_var + ". Set $" + path_var + " = path. Set $" + to_var + " = path[-1]"  


# Called each time this task is entered.
func _enter() -> void:
	_map = blackboard.get_var("map")


func _tick(_delta: float) -> Status:
	var target: Vector3 = blackboard.get_var(to_var)
	var path: PackedVector3Array = _map.get_world_path(agent.global_position, target)
	var budget: int = blackboard.get_var(budget_var, path.size())

	if budget < path.size(): path.resize(budget)

	blackboard.set_var(path_var, path)

	if path.size() > 0: blackboard.set_var(to_var, path[path.size() - 1])
	
	return SUCCESS
