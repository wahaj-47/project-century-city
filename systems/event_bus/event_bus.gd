extends Node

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