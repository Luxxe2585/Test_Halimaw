extends EnemyAction

@export var exposed_duration := 1
@export var weak_duration := 1

const EXPOSED_STATUS = preload("res://statuses/exposed.tres")
const WEAK_STATUS = preload("res://statuses/weak.tres")



func  perform_action() -> void:
	if not enemy or not target:
		return
	
	
	var status_effect := StatusEffect.new()
	var exposed := EXPOSED_STATUS.duplicate()
	var weak := WEAK_STATUS.duplicate()
	exposed.duration = exposed_duration
	weak.duration = weak_duration
	status_effect.status = exposed
	status_effect.sound = sound
	status_effect.execute([target])
	status_effect.status = weak
	status_effect.sound = sound
	status_effect.execute([target])
	
	status_effect.execute([target])
	
	

	Events.enemy_action_completed.emit(enemy)
