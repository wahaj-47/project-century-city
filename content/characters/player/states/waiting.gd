extends LimboState

func _enter() -> void:
	var character = agent as Character
	character.end_turn()
