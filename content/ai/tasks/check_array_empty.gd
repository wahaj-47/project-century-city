## ArrayEmpty
@tool
extends BTCondition

@export var array_var: StringName

# Display a customized name (requires @tool).
func _generate_name() -> String:
	return "ArrayEmpty: [].is_empty" if array_var.is_empty() else "ArrayEmpty: " + array_var + ".is_empty()"


# Called each time this task is ticked (aka executed).
func _tick(_delta: float) -> Status:
	var array = blackboard.get_var(array_var)
	
	if array.is_empty(): return SUCCESS
	return FAILURE


# Strings returned from this method are displayed as warnings in the behavior tree editor (requires @tool).
func _get_configuration_warnings() -> PackedStringArray:
	var warnings := PackedStringArray()
	return warnings

