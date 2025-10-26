extends EnemyAction

@export var battle_stats: BattleStats


func is_performable() -> bool:
	if not enemy:
		return false
	
	var enemy_handler := get_tree().get_first_node_in_group("enemy_handler")
	var allies := enemy_handler.get_children()

	return allies.size() == 1


func perform_action() -> void:
	var enemy_handler := get_tree().get_first_node_in_group("enemy_handler")
	if not enemy_handler:
		return

	enemy_handler.setup_minions(battle_stats)
	
	

	get_tree().create_timer(0.6).timeout.connect(
		func(): Events.enemy_action_completed.emit(enemy)
	)
