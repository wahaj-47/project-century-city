## CheckArraySize
@tool
extends BTCondition

@export var variable: StringName
@export var check_type: LimboUtility.CheckType
@export var value: BBInt

# Display a customized name (requires @tool).
func _generate_name() -> String:
	return "CheckArraySize: $" + variable + ".size() " + LimboUtility.get_check_operator_string(check_type) + " " + value.to_string()


# Called each time this task is ticked (aka executed).
func _tick(_delta: float) -> Status:
	if not blackboard.has_var(variable):
		return FAILURE
	
	var array = blackboard.get_var(variable)
	var v = value.get_value(scene_root, blackboard)

	if LimboUtility.perform_check(check_type, array.size(), v): return SUCCESS
	return FAILURE


# Strings returned from this method are displayed as warnings in the behavior tree editor (requires @tool).
func _get_configuration_warnings() -> PackedStringArray:
	var warnings := PackedStringArray()
	return warnings
