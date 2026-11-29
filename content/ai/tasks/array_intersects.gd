## ArrayContains
@tool
extends BTAction

@export var source_var: StringName
@export var candidates_var: StringName
@export var output_var: StringName

var _source: Array
var _candidates: Array

# Display a customized name (requires @tool).
func _generate_name() -> String:
	return "ArrayIntersects: $" + source_var + " intersects $" + candidates_var + ". Set $" + output_var + " = intersection" 


# Called each time this task is entered.
func _enter() -> void:
	_candidates = blackboard.get_var(candidates_var)


# Called each time this task is ticked (aka executed).
func _tick(_delta: float) -> Status:
	_source = blackboard.get_var(source_var)

	if _source == null or _candidates == null: return FAILURE

	for candidate in _candidates:
		for source in _source:
			if _equal(candidate, source):
				blackboard.set_var(output_var, candidate)
				return SUCCESS
	
	return FAILURE
	 

func _equal(a: Variant, b: Variant) -> bool:
	if a is Vector2 or a is Vector3:
		return a.is_equal_approx(b)
	
	return a == b


# Strings returned from this method are displayed as warnings in the behavior tree editor (requires @tool).
func _get_configuration_warnings() -> PackedStringArray:
	var warnings := PackedStringArray()
	return warnings
