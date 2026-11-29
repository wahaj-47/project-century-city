## FindAdjacentTiles
@tool
extends BTAction


# Display a customized name (requires @tool).
func _generate_name() -> String:
	return "FindAdjacentTiles: [left, right, forward, backward]"


# Called each time this task is ticked (aka executed).
func _tick(_delta: float) -> Status:
	var current_tile = agent.global_position
	current_tile.y = 0

	var directions = [
		Vector3(1, 0, 0),
		Vector3(-1, 0, 0),
		Vector3(0, 0, 1),
		Vector3(0, 0, -1)
	]

	var adjacent_tiles = []

	for direction in directions:
		adjacent_tiles.append(current_tile + direction * Constants.tile_size)

	blackboard.set_var('adjacent_tiles', adjacent_tiles)

	return SUCCESS


# Strings returned from this method are displayed as warnings in the behavior tree editor (requires @tool).
func _get_configuration_warnings() -> PackedStringArray:
	var warnings := PackedStringArray()
	return warnings

