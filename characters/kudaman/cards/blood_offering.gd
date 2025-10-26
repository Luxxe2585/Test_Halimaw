extends Card

const EXPOSED_STATUS = preload("res://statuses/exposed.tres")

var exposed_duration := 2
var cards_drawn := 2


func get_default_tooltip() -> String:
	return tooltip_text


func get_updated_tooltip(player_modifiers: ModifierHandler, enemy_modifiers: ModifierHandler) -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var tree := targets[0].get_tree()
	var players = tree.get_nodes_in_group("player")
	if players.size() > 0:
		var player = players[0] as Player
		var char_stats = player.stats
		char_stats.mana += 2
	
	
	var status_effect := StatusEffect.new()
	var exposed := EXPOSED_STATUS.duplicate()
	exposed.duration = exposed_duration
	status_effect.status = exposed
	status_effect.execute(targets)
	
	var card_draw_effect := CardDrawEffect.new()
	card_draw_effect.cards_to_draw = cards_drawn
	card_draw_effect.execute(targets)
	
	var damage_effect := DamageEffect.new()
	damage_effect.amount = 6
	damage_effect.receiver_modifier_type = Modifier.Type.NO_MODIFIER  
	damage_effect.sound = sound
	damage_effect.execute(targets)
