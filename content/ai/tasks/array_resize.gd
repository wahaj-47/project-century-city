@tool
extends BTAction

enum Resizing {
	ABSOLUTE,
	RELATIVE,
}

@export var array_var: StringName
@export var mode: Resizing = Resizing.ABSOLUTE
@export var size_var: BBInt


func _generate_name() -> String:
	var size_str := size_var.to_string() if size_var else "0"
	return "ArrayResize: %s.resize(%s%s)%s" % [
		LimboUtility.decorate_var(array_var),
		LimboUtility.decorate_var(array_var) + ".size()" if mode == Resizing.RELATIVE else "",
		size_str,
		LimboUtility.decorate_output_var(array_var)
	]


func _tick(_delta: float) -> Status:
	if not blackboard.has_var(array_var):
		return FAILURE

	var array: Array = blackboard.get_var(array_var)
	var size_val: int = size_var.get_value(scene_root, blackboard) if size_var else 0

	var target_size: int = size_val
	if mode == Resizing.RELATIVE:
		target_size = maxi(0, array.size() + size_val)

	if array.resize(target_size) != OK: return FAILURE

	blackboard.set_var(array_var, array)
	return SUCCESS
