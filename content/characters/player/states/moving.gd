extends LimboState

var _actor: Character
var _path: PackedVector3Array
var _step: int = 1;


func _enter() -> void:
	if not blackboard.has_var("player_path"): dispatch(&"movement_ended")

	_path = blackboard.get_var("player_path")
	_actor = agent as Character
	_step = 1

	if _path.size() < 2:
		push_error("Path is empty.")
		dispatch(&'movement_ended')
		return

	_actor.commit_turn()
	_actor.apply_movement(_path[_step], true, _on_movement_finished)


func _on_movement_finished() -> void:
	_step += 1
	
	if _step < _path.size(): _actor.apply_movement(_path[_step], true, _on_movement_finished)
	else: dispatch(&'movement_ended')
