extends Node

var turn: Constants.ActorType = Constants.ActorType.PLAYER:
	set(v):
		turn = v
		Events.emit_signal("turn_started", turn)
		
var active_enemy_count: int = 0


## Activates an actor for their turn
## [br]
## [code]actor: ActorType[/code] - The actor to activate
## [br]
## This is used to track how many actors are active
func activate(actor: Constants.ActorType):
	if actor != Constants.ActorType.ENEMY: return
	
	active_enemy_count += 1


## Ends the current turn
## [br]
## [code]actor: ActorType[/code] - The actor that ended the turn
## [code]turn_budget[/code] - Turn budget that actor used
func end_turn(actor: Constants.ActorType):
	if actor == Constants.ActorType.ENEMY:
		active_enemy_count -= 1
		if active_enemy_count > 0:
			return

	Events.emit_signal("turn_ended", actor)
	var enemy_count = get_tree().get_node_count_in_group("Enemy")

	# Setting the turn emits the turn_started signal, starting the next turn
	turn = (
		Constants.ActorType.ENEMY
		if actor == Constants.ActorType.PLAYER and enemy_count > 0
		else Constants.ActorType.PLAYER
	)