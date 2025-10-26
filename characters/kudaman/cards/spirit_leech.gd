extends Card

const REGEN_STATUS = preload("res://statuses/regen.tres")

var base_damage := 7
var regen_amount := 4


func get_default_tooltip() -> String:
	return tooltip_text % base_damage


func get_updated_tooltip(player_modifiers: ModifierHandler, enemy_modifiers: ModifierHandler) -> String:
	var modified_damage := player_modifiers.get_modified_value(base_damage, Modifier.Type.DMG_DEALT)
	
	if enemy_modifiers:
		modified_damage = enemy_modifiers.get_modified_value(modified_damage, Modifier.Type.DMG_TAKEN)
		
	return tooltip_text % modified_damage


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var damage_effect := DamageEffect.new()
	damage_effect.amount = modifiers.get_modified_value(base_damage, Modifier.Type.DMG_DEALT)
	damage_effect.sound = sound
	damage_effect.execute(targets)
	
	
	var tree := targets[0].get_tree()
	var players = tree.get_nodes_in_group("player")
	if players.size() > 0:
		var status_effect := StatusEffect.new()
		var regen := REGEN_STATUS.duplicate()
		regen.duration = regen_amount
		status_effect.status = regen
		status_effect.execute([players[0]])
	
	
