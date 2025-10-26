extends EnemyAction

const FRAIL_STATUS := preload("res://statuses/frail.tres")
const WEAK_STATUS := preload("res://statuses/weak.tres")
const EXPOSED_STATUS := preload("res://statuses/exposed.tres")

@export var exposed_stacks := 2
@export var weak_stacks := 2
@export var frail_stacks := 2


func is_performable() -> bool:
	if enemy.stats.sequence_order == 1:
		return true
	
	return false


func perform_action() -> void:
	if not enemy or not target:
		return
	
	
	var frail_effect := StatusEffect.new()
	var frail := FRAIL_STATUS.duplicate()
	frail.stacks = frail_stacks
	frail_effect.status = frail
	frail_effect.execute([target])
	
	var exposed_effect := StatusEffect.new()
	var exposed := EXPOSED_STATUS.duplicate()
	exposed.stacks = exposed_stacks
	exposed_effect.status = exposed
	exposed_effect.execute([target])
	
	var weak_effect := StatusEffect.new()
	var weak := WEAK_STATUS.duplicate()
	weak.stacks = weak_stacks
	weak_effect.status = weak
	weak_effect.execute([target])
	
	
	
	enemy.stats.sequence_order += 1
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
