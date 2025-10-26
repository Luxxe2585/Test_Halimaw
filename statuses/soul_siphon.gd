class_name SoulSiphonStatus
extends Status


func get_tooltip() -> String:
	return tooltip

func initialize_status(target: Node) -> void:
	if not Events.enemy_died.is_connected(_on_enemy_died):
		Events.enemy_died.connect(_on_enemy_died.bind(target))


func _on_enemy_died(enemy: Enemy, target: Node) -> void:
	if stacks > 0:
		apply_status(target)
	


func apply_status(target: Node) -> void:
		if target is Player:
			var char_stats: CharacterStats = target.stats
			char_stats.mana += 1
			char_stats.stats_changed.emit()
		
			var card_draw_effect := CardDrawEffect.new()
			card_draw_effect.cards_to_draw = 1
			card_draw_effect.execute([target])
