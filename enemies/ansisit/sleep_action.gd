extends EnemyAction


func is_performable() -> bool:
	if not enemy:
		return false
	
	return enemy.stats.sequence_order == 2


func perform_action() -> void:
	if not enemy:
		return
	
	enemy.stats.is_readied = true
	enemy.stats.sequence_order = 0
	
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)


func update_intent_text() -> void:
	intent.current_text = intent.base_text
