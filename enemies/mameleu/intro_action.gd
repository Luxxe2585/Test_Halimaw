extends EnemyAction

const PLATED_STATUS := preload("res://statuses/plated_armor.tres")

@export var plate_stacks := 30


func is_performable() -> bool:
	if enemy.stats.sequence_order == 1:
		return true
	
	return false


func perform_action() -> void:
	if not enemy or not target:
		return
	
	
	var status_effect := StatusEffect.new()
	var strength := PLATED_STATUS.duplicate()
	strength.stacks = plate_stacks
	status_effect.status = strength
	status_effect.execute([enemy])
	
	enemy.stats.sequence_order += 1
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
