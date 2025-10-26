class_name GameEventPool
extends Resource

@export var events: Array[GameEvent]

func get_random_event() -> GameEvent:
	if events.is_empty():
		return null
	var index := RNG.instance.randi() % events.size()
	return events.pop_at(index)
