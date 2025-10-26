extends Card

const CHANT_STATUS := preload("res://statuses/chant.tres")

var base_block := 18
var heal_amount := 5


func get_default_tooltip() -> String:
	return tooltip_text % base_block


func get_updated_tooltip(player_modifiers: ModifierHandler, enemy_modifiers: ModifierHandler) -> String:
	var modified_block := player_modifiers.get_modified_value(base_block, Modifier.Type.BLOCK_GAINED)
	
	return tooltip_text % modified_block


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var heal_effect := HealEffect.new()
	heal_effect.amount = heal_amount
	heal_effect.execute(targets)
	
	var block_effect := BlockEffect.new()
	block_effect.sound = sound
	block_effect.amount = base_block
	block_effect.execute(targets)
	
	var status_effect := StatusEffect.new()
	var chant := CHANT_STATUS.duplicate()
	chant.duration = 1
	status_effect.status = chant
	status_effect.execute(targets)
