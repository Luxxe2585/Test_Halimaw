extends Card

const  STRENGTH_STATUS = preload("res://statuses/strength.tres")

var strength_stacks := 1
var cards_drawn := 1



func get_default_tooltip() -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var strength := STRENGTH_STATUS.duplicate()
	
	strength.duration = strength_stacks
	status_effect.status = strength
	status_effect.execute(targets)
	

	var card_draw_effect := CardDrawEffect.new()
	card_draw_effect.cards_to_draw = cards_drawn
	card_draw_effect.execute(targets)
