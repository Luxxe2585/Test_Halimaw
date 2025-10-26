#costly defense
extends Card

const ENERGIZED_STATUS = preload("res://statuses/energized.tres")

var base_block := 25
var energy_gain := 2


func get_default_tooltip() -> String:
	return tooltip_text % base_block


func get_updated_tooltip(player_modifiers: ModifierHandler, _enemy_modifiers: ModifierHandler) -> String:
	var modified_block = player_modifiers.get_modified_value(base_block, Modifier.Type.BLOCK_GAINED)
	return tooltip_text % modified_block


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var block_effect := BlockEffect.new()
	block_effect.amount = base_block
	block_effect.sound = sound
	block_effect.execute(targets)

	var status_effect := StatusEffect.new()
	var energized := ENERGIZED_STATUS.duplicate()
	energized.mana_gain = energy_gain
	energized.duration = 1
	status_effect.status = energized
	status_effect.execute(targets)
