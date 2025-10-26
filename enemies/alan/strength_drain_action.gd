extends EnemyAction

const STRENGTH_STATUS = preload("res://statuses/strength.tres")

@export var stacks_per_action := 1


func is_performable() -> bool:
	if not enemy:
		return false
		
	return (enemy.stats.sequence_order % 3) == 1


func perform_action() -> void:
	if not enemy or not target:
		return
	
	var enemy_strength := STRENGTH_STATUS.duplicate()
	enemy_strength.stacks = stacks_per_action
	
	var player_strength := STRENGTH_STATUS.duplicate()
	player_strength.stacks = -stacks_per_action  # Negative to reduce strength
	
	var status_effect := StatusEffect.new()
	status_effect.status = enemy_strength
	status_effect.execute([enemy])
	
	status_effect = StatusEffect.new()
	status_effect.status = player_strength
	status_effect.execute([target])
	
	enemy.stats.sequence_order += 1
	
	SFXPlayer.play(sound)
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
