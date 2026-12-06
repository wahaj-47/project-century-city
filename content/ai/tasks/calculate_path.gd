@tool
extends BTAction

@export var to_var: StringName
@export var budget_var: BBInt
@export var path_var: StringName

var _map: AStarGridMap


# Display a customized name (requires @tool).
func _generate_name() -> String:
	return "CalculatePath: Compute path to $" + to_var + ". Budget = " + budget_var.to_string() + ". Set $" + path_var + " = path. Set $" + to_var + " = path[-1]"  


# Called each time this task is entered.
func _enter() -> void:
	_map = blackboard.get_var("map")


func _tick(_delta: float) -> Status:
	if to_var.is_empty(): return FAILURE
	
	var target: Vector3 = blackboard.get_var(to_var)
	var path: PackedVector3Array = _map.get_world_path(agent.global_position, target)
	var budget: int = budget_var.get_value(scene_root, blackboard, path.size())

	if budget < path.size(): path.resize(budget)
	if path.size() > 2 and target.is_equal_approx(path[path.size() - 1]): path.resize(path.size() - 1)
	
	blackboard.set_var(path_var, path)
	if path.size() > 0: blackboard.set_var(to_var, path[path.size() - 1])
	
	return SUCCESS
