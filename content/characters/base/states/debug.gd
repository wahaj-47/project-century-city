extends LimboState

@export var enabled: bool = false

func _enter() -> void:
	if not enabled: return
	print(agent.name, " entering: ", name)


func _exit() -> void:
	if not enabled: return
	print(agent.name, " exiting: ", name)
