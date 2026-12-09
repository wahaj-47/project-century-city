extends LimboState

@onready var crosshair = %Crosshair

func _enter() -> void:
	print(agent.name, " is dead.")

	var character = agent as Character
	character.end_turn()
	character.disable_movement()
	character.disable_interaction()
	character.collision.disabled = true
	crosshair.hide()


func _exit() -> void:
	print(agent.name, " is alive again.")
