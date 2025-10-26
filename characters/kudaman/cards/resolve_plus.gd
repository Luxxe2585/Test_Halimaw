extends Card

const  STRENGTH_STATUS = preload("res://statuses/strength.tres")

var strength_stacks := 5
var cards_discarded := 1



func get_default_tooltip() -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var strength := STRENGTH_STATUS.duplicate()
	
	strength.duration = strength_stacks
	status_effect.status = strength
	status_effect.execute(targets)
	

	var card_discard_effect := DiscardRandomEffect.new()
	card_discard_effect.amount = cards_discarded
	card_discard_effect.execute(targets)
