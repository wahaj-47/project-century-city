extends Node

var turn: Constants.ActorType = Constants.ActorType.PLAYER:
	set(v): 
		turn = v
		turn_started.emit(v)
		
var active_enemy_count: int = 0

## Emitted when a turn starts
## [br]
## [code]actor: ActorType[/code] - The actor whose turn started.
signal turn_started(actor_type: Constants.ActorType)

## Emitted when a turn has been committed
## [br]
## [code]actor: ActorType[/code] - The actor who committed.
signal turn_committed(actor_type: Constants.ActorType)

## Emitted when a turn ends
## [br]
## [code]actor: ActorType[/code] - The actor whose turn ended.
signal turn_ended(actor_type: Constants.ActorType)


## Activates an actor for their turn
## [br]
## [code]actor: ActorType[/code] - The actor to activate
## [br]
## This is used to track how many actors are active
func activate(actor: Constants.ActorType):
	if actor != Constants.ActorType.ENEMY: return
	
	active_enemy_count += 1


func commit_turn(actor: Constants.ActorType):
	turn_committed.emit(actor)


## Ends the current turn
## [br]
## [code]actor: ActorType[/code] - The actor that ended the turn
## [code]turn_budget[/code] - Turn budget that actor used
func end_turn(actor: Constants.ActorType):
	if actor == Constants.ActorType.ENEMY:
		active_enemy_count -= 1
		if active_enemy_count > 0:
			return

	turn_ended.emit(actor)

	var enemy_count = get_tree().get_node_count_in_group("Enemy")

	# Setting the turn emits the turn_started signal, starting the next turn
	turn = (
		Constants.ActorType.ENEMY
		if actor == Constants.ActorType.PLAYER and enemy_count > 0
		else Constants.ActorType.PLAYER
	)