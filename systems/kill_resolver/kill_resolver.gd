extends Node

var pending_deaths: Dictionary[int, int] = {}


func _ready() -> void:
	Events.turn_started.connect(reset.unbind(1))


func request_kill(instigator: Node, target: Node) -> bool:
	var instigator_id := instigator.get_instance_id()
	var target_id := target.get_instance_id()

	if pending_deaths.has(instigator_id) or pending_deaths.has(target_id): return false

	pending_deaths[target_id] = instigator_id
	return true


func reset() -> void:
	pending_deaths.clear()