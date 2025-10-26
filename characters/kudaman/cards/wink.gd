extends Card

const EXPOSED_STATUS = preload("res://statuses/exposed.tres")

var exposed_duration := 1


func get_default_tooltip() -> String:
	return tooltip_text


func get_updated_tooltip(player_modifiers: ModifierHandler, enemy_modifiers: ModifierHandler) -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var exposed := EXPOSED_STATUS.duplicate()
	exposed.duration = exposed_duration
	status_effect.status = exposed
	status_effect.execute(targets)
	
	
	var tree := targets[0].get_tree()
	var players = tree.get_nodes_in_group("player")
	if players.size() > 0:
		var card_draw_effect := CardDrawEffect.new()
		card_draw_effect.cards_to_draw = 1
		card_draw_effect.execute([players[0]])
	
