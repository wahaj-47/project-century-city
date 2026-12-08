## FollowPath
@tool
extends BTAction

@export var path_var: StringName

var _step = 1
var _character: Character
var _path: PackedVector3Array


# Display a customized name (requires @tool).
func _generate_name() -> String:
	return "FollowPath: " + LimboUtility.decorate_var(path_var)


func _enter() -> void:
	_step = 1
	_character = agent as Character
	_path = blackboard.get_var(path_var)
	
	_character.apply_movement(_path[_step], true, _on_movement_finished)


# Called each time this task is ticked (aka executed).
func _tick(_delta: float) -> Status:
	if path_var.is_empty(): return FAILURE
	if _path.is_empty(): return FAILURE

	if _step < _path.size() or _character.is_moving: 
		return RUNNING

	return SUCCESS


# Strings returned from this method are displayed as warnings in the behavior tree editor (requires @tool).
func _get_configuration_warnings() -> PackedStringArray:
	var warnings := PackedStringArray()
	return warnings


func _on_movement_finished():
	_step += 1

	if _step >= _path.size(): return

	_character.apply_movement(_path[_step], true, _on_movement_finished)
