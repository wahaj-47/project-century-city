extends LimboState

func _enter() -> void:
	print(agent.name, " is dead.")
	%Crosshair.hide()
	GameState.end_turn(agent.actor_type)