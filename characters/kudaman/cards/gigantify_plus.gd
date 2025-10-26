extends Card

const  GIANT_STATUS = preload("res://statuses/giant.tres")

var giant_stacks := 2


func get_default_tooltip() -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], _modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var giant := GIANT_STATUS.duplicate()
	
	giant.duration = giant_stacks
	status_effect.sound = sound
	status_effect.status = giant
	status_effect.execute(targets)
