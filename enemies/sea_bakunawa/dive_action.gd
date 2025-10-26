extends EnemyAction

const INTANGIBLE_STATUS := preload("res://statuses/intangible.tres")

@export var intangible_stacks := 1

func is_performable() -> bool:
	if (enemy.stats.sequence_order % 3) == 0:
		return true
	
	return false


func perform_action() -> void:
	if not enemy or not target:
		return
	
	var intangible_effect := StatusEffect.new()
	var intangible_status := INTANGIBLE_STATUS.duplicate()
	intangible_status.stacks = intangible_stacks
	intangible_effect.status = intangible_status
	intangible_effect.execute([enemy])
	
	
	enemy.stats.sequence_order += 1
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
