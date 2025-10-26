extends EnemyAction

const FRAIL_STATUS := preload("res://statuses/frail.tres")
const WEAK_STATUS := preload("res://statuses/weak.tres")
const STRENGTH_STATUS := preload("res://statuses/strength.tres")

@export var exposed_stacks := 3
@export var weak_stacks := 3
@export var strength_stacks := 3


func is_performable() -> bool:
	if (enemy.stats.sequence_order % 3) == 0:
		return true
	
	return false


func perform_action() -> void:
	if not enemy or not target:
		return
	
	var frail_effect := StatusEffect.new()
	var frail_status := FRAIL_STATUS.duplicate()
	frail_status.stacks = exposed_stacks
	frail_effect.status = frail_status
	frail_effect.execute([target])
	
	var weak_effect := StatusEffect.new()
	var weak_status := WEAK_STATUS.duplicate()
	weak_status.stacks = weak_stacks
	weak_effect.status = weak_status
	weak_effect.execute([target])
	
	var status_effect := StatusEffect.new()
	var strength := STRENGTH_STATUS.duplicate()
	strength.stacks = strength_stacks
	status_effect.status = strength
	status_effect.execute([enemy])
	
	enemy.stats.sequence_order += 1
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
