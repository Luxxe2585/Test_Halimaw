extends Card

const REGEN_STATUS = preload("res://statuses/regen.tres")
const STRENGTH_STATUS = preload("res://statuses/strength.tres")


var regen_duration := 6
var strength_stacks := 2


func get_default_tooltip() -> String:
	return tooltip_text


func get_updated_tooltip(player_modifiers: ModifierHandler, enemy_modifiers: ModifierHandler) -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var regen := REGEN_STATUS.duplicate()
	regen.duration = regen_duration
	status_effect.status = regen
	status_effect.execute(targets)
	
	var strength_effect := StatusEffect.new()
	var strength := STRENGTH_STATUS.duplicate()
	strength.stacks = strength_stacks
	status_effect.status = strength
	status_effect.execute(targets)
		
