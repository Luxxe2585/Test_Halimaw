extends EnemyAction



func is_performable() -> bool:
	if (enemy.stats.sequence_order % 2) == 0:
		return true
	
	return false


func perform_action() -> void:

	enemy.stats.sequence_order += 1
	
	
	await get_tree().create_timer(0.5).timeout
	Events.enemy_action_completed.emit(enemy)
