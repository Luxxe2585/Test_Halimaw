extends Card

const WEAK_STATUS = preload("res://statuses/weak.tres")
const STRENGTH_STATUS = preload("res://statuses/strength.tres")


var weak_duration := 2
var strength_stacks := 4


func get_default_tooltip() -> String:
	return tooltip_text


func get_updated_tooltip(player_modifiers: ModifierHandler, enemy_modifiers: ModifierHandler) -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var weak := WEAK_STATUS.duplicate()
	weak.duration = weak_duration
	status_effect.status = weak
	status_effect.execute(targets)
	
	var tree := targets[0].get_tree()
	var players = tree.get_nodes_in_group("player")
	if players.size() > 0:
		var strength_effect := StatusEffect.new()
		var strength := STRENGTH_STATUS.duplicate()
		strength.stacks = strength_stacks
		strength_effect.status = strength
		strength_effect.execute([players[0]])
		
