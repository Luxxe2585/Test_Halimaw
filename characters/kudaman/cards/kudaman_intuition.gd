extends Card

const  INTUITION_STATUS = preload("res://statuses/intuition.tres")

var int_stacks = 1

func get_default_tooltip() -> String:
	return tooltip_text


func apply_effects(targets: Array[Node], _modifiers: ModifierHandler) -> void:
	var status_effect := StatusEffect.new()
	var intuition := INTUITION_STATUS.duplicate()
	
	intuition.stacks = int_stacks
	status_effect.sound = sound
	status_effect.status = intuition
	status_effect.execute(targets)
