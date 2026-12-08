extends LimboState

@onready var crosshair = %Crosshair


func _enter() -> void:
	print(agent.name, " is dead.")

	var character = agent as Character
	character.end_turn()
	crosshair.hide()