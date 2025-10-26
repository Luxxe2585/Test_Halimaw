extends EnemyAction

const FRAIL_STATUS := preload("res://statuses/frail.tres")
const WEAK_STATUS := preload("res://statuses/weak.tres")
const STRENGTH_STATUS := preload("res://statuses/strength.tres")

@export var exposed_stacks := 3
@export var weak_stacks := 3
@export var strength_stacks := 3


func is_performable() -> bool:
	if enemy.stats.sequence_order == 1:
		return true
	
	return false


func perform_action() -> void:
	if not enemy or not target:
		return
	
	
	var status_effect := StatusEffect.new()
	var strength := STRENGTH_STATUS.duplicate()
	strength.stacks = strength_stacks
	status_effect.status = strength
	status_effect.execute([enemy])
	
	enemy.stats.sequence_order += 1
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
